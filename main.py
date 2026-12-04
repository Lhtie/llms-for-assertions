import os
import argparse
from prompting import *
from llm import modelpaths, load_model, move_inputs_to_model, run_model
from checkers.probchecker import generate_with_logprobs, write_logprob_file

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--codedir", type=str, default="./codes")
    parser.add_argument("--resultdir", type=str, default="./results")
    parser.add_argument("--codelist", nargs='+', default=[])
    parser.add_argument("--modellist", nargs='+', default=[])
    parser.add_argument("--nsamples", type=int, default=3)
    parser.add_argument("--prompt", type=str, default="default")
    parser.add_argument("--temp", type=float, default=0.0)
    parser.add_argument("--onemsg", type=bool, default=True)
    parser.add_argument("--logprob", default=False, action="store_true")
    parser.add_argument("--write", default=False, action="store_true")
    parser.add_argument("--resume", action="store_true", help="Skip complete saved generations")
    parser.add_argument("--max-tokens", type=int, default=1024)
    parser.add_argument("--omit-target-implementation", action="store_true",
                        help="Generation ablation: hide only the target method body; preserve NL, signature, examples and checker inputs")
    parser.add_argument("--completion-marker", action="store_true", help="Emit a flushed marker before model teardown")
    args = parser.parse_args()

    for mkey in modelpaths:
        if(len(args.modellist) != 0 and mkey not in args.modellist):
            continue

        mpath = modelpaths[mkey]
        mname = mpath.split("/")[-1]
        params = "-".join([args.prompt, str(args.temp), str(args.onemsg)]) # add temp, generation method etc here
        if args.omit_target_implementation:
            params += "-no-target-implementation"
        dirname = args.resultdir + "/" + mname + "/" + params
        assert mname and params

        tokenizer, model, devices = load_model(mkey)

        for f in os.listdir(args.codedir):
            if(len(args.codelist) != 0 and f.split('.')[-1] not in args.codelist):
                continue

            saved = os.path.join(dirname, f)
            if args.resume and args.write:
                required = [saved, saved + '.extract'] + ([saved + '.logprob'] if args.logprob else [])
                if all(os.path.isfile(path) for path in required):
                    with open(saved + '.extract') as fd:
                        complete = fd.read().count('-' * 20) == args.nsamples
                    if complete:
                        continue

            fd = open(os.path.join(args.codedir, f), "r")
            code = fd.read()
            fd.close()

            langid = f.split('.')[-2]

            prompt = transform(mkey, args.prompt, tokenizer, code, langid, args.onemsg,
                               omit_target_body=args.omit_target_implementation)

            allrspnse, allasrts = "", ""
            logprob_scores = []
            for _ in range(args.nsamples):
                if args.logprob:
                    response, logprob_score = generate_with_logprobs(
                        mkey, model, tokenizer, devices, prompt, args.temp, args.max_tokens
                    )
                    logprob_scores.append(logprob_score)
                else:
                    response = run_model(mkey, model, tokenizer, devices, prompt, args.temp, args.max_tokens)
                extraction_response = response.rsplit('</think>', 1)[-1] if mkey in {'ds-r1-32', 'muse30', 'gpt-oss-20'} else response
                asrt = extract(args.prompt, extraction_response, langid)
                allrspnse += response + '\n' + "-"*20 + '\n'
                allasrts += asrt + '\n' + "-"*20 + '\n'

            if(args.write):
                os.makedirs(dirname, exist_ok=True)
                fd = open(os.path.join(dirname, f), "w")
                fd.write(allrspnse)
                fd.close()
                fd = open(os.path.join(dirname, f + ".extract"), "w")
                fd.write(allasrts)
                fd.close()
                if args.logprob:
                    write_logprob_file(os.path.join(dirname, f + ".logprob"), logprob_scores)
            else:
                print("#"*10, dirname + "/" + f, "#"*10)
                print(allrspnse)
                print("#"*20)
                print("#"*10, dirname + "/" + f + ".extract", "#"*10)
                print(allasrts)
                print("#"*20)
                if args.logprob:
                    print("#"*10, dirname + "/" + f + ".logprob", "#"*10)
                    print(logprob_scores)
                    print("#"*20)
                
        if args.completion_marker:
            print(f"Generation complete: {dirname}", flush=True)
        del model
        del tokenizer
