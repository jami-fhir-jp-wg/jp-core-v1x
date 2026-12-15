この章ではJP Core Clientの期待される機能について説明する。
JP Core Serverによってサポートされる FHIR プロファイル・RESTful操作・検索パラメータの完全なリストを定義する。  
JP Core Clientは個別のユースケースや意味的な要請に応じてこれらのリストを通じて必要なデータにアクセスすることができる。

検索パラメータの期待度は、対象プロファイルの全てでMustSupportが付与されている要素に対応する検索パラメータのみを必須（**SHALL**）とし、それ以外は推奨（**SHOULD**）以下としている。詳細は[Must SupportとCardinality(多重度)のルール](guide-mustSupportCardinality.html)を参照のこと。

## RESTful Capabilities by Resource/Profile:

{% include markdown-link-references.md %}