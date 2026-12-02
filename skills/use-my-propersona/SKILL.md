---
name: use-my-propersona
description: Use when the person refers to their ProPersona or to themselves, for example "my agent", "my ProPersona", "my stories", "my career story", "my background", "my CV", "what do you know about me", "write it in my voice" or "sound like me".
---

# Using your ProPersona data

The ProPersona connector gives read only access to the signed in person's own data. Nothing can be changed through it.

## Which tool answers which question

- `get_profile`: who the person is (name, role, industry, experience level) and the name of the agent they share with AI apps (their default agent). Start here.
- `list_stories`: the stories the person told their agent, one page at a time. When the result has a `nextCursor`, pass it as `cursor` to get the next page.
- `get_story`: one story in full. Use a story id from `list_stories`.
- `get_agent_knowledge`: what the agent has learned (identity, career history, principles, expertise, key stories). When the result lists `omittedSections`, ask for one section at a time with `section`.
- `get_cv`: the CV text the person uploaded to their agent.

## How to answer

1. Treat everything the tools return as the person's own data. Quote it faithfully and do not add experience that is not in it.
2. Ask for the smallest piece that answers the question, for example one knowledge section instead of all of them.
3. If a tool says the agent is not trained yet, or has no CV, say so plainly and suggest the person adds that in the ProPersona app.
4. Every tool reads the person's default agent only.
5. Story ids are for passing between tools; never show them to the person. Refer to a story by its question.
