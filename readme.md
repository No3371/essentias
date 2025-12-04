Essentias is a project designed to define a sqlite schema that help facilitate detailed world definition and rich npc reasoning for highly dynamic simulated virtual world.

The whole framework is based on several core elements: relation, concept, param, instance, event and knowledge.

A **relation** is a semantic link type between entities (e.g., "is a class of", "is part of", "is capable of", "is caused by"). Relations include scope modifiers for context (location, time, purpose).

A **concept** is an idea, a notion, or just anything that is identified by a word. Concepts can relate to other concepts and hold parameter values. Unique individuals (named NPCs, player characters) are also concepts.

A **param** is a typed attribute (boolean, numeric, or string) that can be attached to concepts, instances, or events to quantify properties like "covering", "sweetness", or "+hp".

An **instance** is a concrete occurrence that is relevant to one or more concepts. Instances inherit relations from relevant concept and can override specific relations.

An **event** is a spatio-temporal occurrence (who do/did what, when, where, why). Technically it can be just represented as instances, but any event, in theory, is totally unique, instead of being an instances of some concepts.

A **knowledge** is what an actor knows or believes. Knowledge is distinct from fact: facts can be unknown, knowledge can be wrong. Actors track certainty levels for each piece of acquired knowledge, enabling beliefs, rumors, and misinformation. Absence of knowledge simply means undefined and the runtime should determine the default/fallback knowledege for the actor in question.