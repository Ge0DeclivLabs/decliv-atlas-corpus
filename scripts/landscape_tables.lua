if not FORMAT:match("latex") then
  return
end

function Code(code)
  return pandoc.RawInline("latex", "\\nolinkurl{" .. code.text .. "}")
end

function Table(table_block)
  return {
    pandoc.RawBlock("latex", "\\begin{landscape}\\footnotesize"),
    table_block,
    pandoc.RawBlock("latex", "\\end{landscape}"),
  }
end
