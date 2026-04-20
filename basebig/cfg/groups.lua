local cfg = {}

cfg.groups = {
	["Dono"] = {
		"dono.permissao",
		"admin.permissao",
		"mod.permissao",
		"suporte.permissao",
		"wl.permissao",
		"polpar.permissao",
		"ticket.permissao",
		"wall.permissao",
		"prop.permissao",
		"imune.permissao",
		"vips.permissao",
		"salario1.servico"	
    },
	["Admin"] = {
		"admin.permissao",
		"mod.permissao",
		"suporte.permissao",
		"wl.permissao",
		"polpar.permissao",
		"wall.permissao",
		"prop.permissao",
		"imune.permissao",
		"ticket.permissao",
		"vips.permissao",
		"salario1.servico"
	},
	["Mod"] = {
		"mod.permissao",
		"suporte.permissao",
		"wl.permissao",
		"polpar.permissao",
		"wall.permissao",
		"ticket.permissao",
		"imune.permissao",
		"salario2.servico"
	},
	["Suporte"] = {
		"suporte.permissao",
		"wl.permissao",
		"ticket.permissao",
		"imune.permissao",
		"salario3.servico"
	},
	["Whitelist"] = {
		"wl.permissao"
	},
	-----------------------------------------------------
	["Juiza"] = {
		_config = {
			title = "Juiza",
			gtype = "alt"
		},
		"juiza.permissao",
		"portadp.permissao",
		"sem.permissao"
	},
	["News"] = {
		_config = {
			title = "News",
			gtype = "job"
		},
		"news.permissao",
		"sem.permissao"	
	},
	["Vendedor"] = {
		_config = {
			title = "Vendedor",
			gtype = "altl"
		},
		"vendedor.permissao",
		"sem.permissao"	
	},
	["Advogado"] = {
		_config = {
			title = "Advogado",
			gtype = "alt"
		},
		"advogado.permissao",
		"sem.permissao"
	},
	-----------------------------------------------------
	-- Recruta
	["Recruta"] = {
		_config = {
			title = "Recruta PMERJ",
			gtype = "job"
		},
		"policia.permissao",
		"pmerj.permissao",
		"recruta.permissao"
	},
	["PaisanaRecruta"] = {
		_config = {
			title = "Recruta Folga",
			gtype = "job"
		},
		"paisanapolicia.permissao",
		"offrecruta.permissao"
	},
	["SoldadoPM"] = {
		_config = {
			title = "Soldado PMERJ",
			gtype = "job"
		},
		"policia.permissao",
		"pmerj.permissao",
		"soldadopm.permissao"
	},
	["PaisanaSoldadoPM"] = {
		_config = {
			title = "Soldado Folga",
			gtype = "job"
		},
		"paisanapolicia.permissao",
		"offsoldadopm.permissao"
	},
	["CaboPM"] = {
		_config = {
			title = "Cabo PMERJ",
			gtype = "job"
		},
		"policia.permissao",
		"pmerj.permissao",
		"cabopm.permissao"
	},
	["PaisanaCaboPM"] = {
		_config = {
			title = "Cabo Folga",
			gtype = "job"
		},
		"paisanapolicia.permissao",
		"offcabopm.permissao"
	},
	["3SargentoPM"] = {
		_config = {
			title = "3° Sargento PMERJ",
			gtype = "job"
		},
		"policia.permissao",
		"pmerj.permissao",
		"3sargentopm.permissao"
	},
	["Paisana3SargentoPM"] = {
		_config = {
			title = "3° Sargento Folga",
			gtype = "job"
		},
		"paisanapolicia.permissao",
		"off3sargentopm.permissao"
	},
	["2SargentoPM"] = {
		_config = {
			title = "2° Sargento PMERJ",
			gtype = "job"
		},
		"policia.permissao",
		"pmerj.permissao",
		"2sargentopm.permissao"
	},
	["Paisana2SargentoPM"] = {
		_config = {
			title = "2° Sargento Folga",
			gtype = "job"
		},
		"paisanapolicia.permissao",
		"off2sargentopm.permissao"
	},
	["1SargentoPM"] = {
		_config = {
			title = "1° Sargento PMERJ",
			gtype = "job"
		},
		"policia.permissao",
		"pmerj.permissao",
		"1sargentopm.permissao"
	},
	["Paisana1SargentoPM"] = {
		_config = {
			title = "1° Sargento Folga",
			gtype = "job"
		},
		"paisanapolicia.permissao",
		"off1sargentopm.permissao"
	},
	["SubTenentePM"] = {
		_config = {
			title = "Sub-Tenente PMERJ",
			gtype = "job"
		},
		"policia.permissao",
		"pmerj.permissao",
		"subtenetepm.permissao"
	},
	["PaisanaSubTenentePM"] = {
		_config = {
			title = "Sub-Tenente Folga",
			gtype = "job"
		},
		"paisanapolicia.permissao",
		"offsubtenetepm.permissao"
	},
	["2TenentePM"] = {
		_config = {
			title = "2° Tenente PMERJ",
			gtype = "job"
		},
		"policia.permissao",
		"pmerj.permissao",
		"2tenentepm.permissao"
	},
	["Paisana2TenentePM"] = {
		_config = {
			title = "2° Tenente Folga",
			gtype = "job"
		},
		"paisanapolicia.permissao",
		"off2tenentepm.permissao"
	},
	["1TenentePM"] = {
		_config = {
			title = "1° Tenente PMERJ",
			gtype = "job"
		},
		"policia.permissao",
		"pmerj.permissao",
		"1tenentepm.permissao"
	},
	["Paisana1TenentePM"] = {
		_config = {
			title = "1° Tenente Folga",
			gtype = "job"
		},
		"paisanapolicia.permissao",
		"off1tenentepm.permissao"
	},
	["CapitaoPM"] = {
		_config = {
			title = "Capitão PMERJ",
			gtype = "job"
		},
		"policia.permissao",
		"pmerj.permissao",
		"capitaopm.permissao"
	},
	["PaisanaCapitaoPM"] = {
		_config = {
			title = "Capitão Folga",
			gtype = "job"
		},
		"paisanapolicia.permissao",
		"offcapitaopm.permissao"
	},
	["MajorPM"] = {
		_config = {
			title = "Major PMERJ",
			gtype = "job"
		},
		"policia.permissao",
		"pmerj.permissao",
		"majorpm.permissao"
	},
	["PaisanaMajorPM"] = {
		_config = {
			title = "Major Folga",
			gtype = "job"
		},
		"paisanapolicia.permissao",
		"offmajorpm.permissao"
	},
	["TCoronelPM"] = {
		_config = {
			title = "Tenente Coronel PMERJ",
			gtype = "job"
		},
		"policia.permissao",
		"pmerj.permissao",
		"tcoronelpm.permissao"
	},
	["PaisanaTCoronelPM"] = {
		_config = {
			title = "Tenente Coronel Folga",
			gtype = "job"
		},
		"paisanapolicia.permissao",
		"offtcoronelpm.permissao"
	},
	["CoronelPM"] = {
		_config = {
			title = "Coronel PMERJ",
			gtype = "job"
		},
		"policia.permissao",
		"pmerj.permissao",
		"coronelpm.permissao"
	},
	["PaisanaCoronelPM"] = {
		_config = {
			title = "Coronel Folga",
			gtype = "job"
		},
		"paisanapolicia.permissao",
		"offcoronelpm.permissao"
	},
	-----------------------------------------------------
	-- Polícia Civil ------------------------------------
	-----------------------------------------------------
	["PolicialCivil"] = {
		_config = {
			title = "Policial Civil",
			gtype = "job"
		},
		"policia.permissao",
		"polpar.permissao",
		"portadp.permissao",
		"pcivil.permissao",
		"sem.permissao"
	},
	["PaisanaCivil"] = {
		_config = {
			title = "P. Civil Folga",
			gtype = "job"
		},
		"paisanacivil.permissao",
		"sem.permissao"
	},
	["LiderCivil"] = {
		_config = {
			title = "LiderCivil",
			gtype = "job"
		},
		"lidercivil.permissao",
		"polpar.permissao",
		"policia.permissao",
		"pcivil.permissao",
		"portadp.permissao"
	},
	["LiderCivilPaisana"] = {
		_config = {
			title = "LiderCivil folga",
			gtype = "job"
		},
		"lidercivilpaisana.permissao",
	},
	["Tor"] = {
		_config = {
			title = "Tatico Rodoviario",
			gtype = "job"
		},
		"policia.permissao",
		"polpar.permissao",
		"portadp.permissao",
		"Tor1.permissao",
		"sem.permissao"
	},
	["Paisanator"] = {
		_config = {
			title = "TOR Folga",
			gtype = "job"
		},
		"paisanator.permissao",
		"sem.permissao"
	},
	["CMDTOR"] = {
		_config = {
			title = "CMD.Tatico Rodoviario",
			gtype = "job"
		},
		"policia.permissao",
		"polpar.permissao",
		"portadp.permissao",
		"Torcdm.permissao",
		"sem.permissao"
	},
	["Paisanacmdtor1"] = {
		_config = {
			title = "CMD Folga",
			gtype = "job"
		},
		"paisanacdm.permissao",
		"sem.permissao"
	},
	----------PF--------------------------------------------
	["Federal"] = {
		_config = {
			title = "Policial Federal",
			gtype = "job"
		},
		"policia.permissao",
		"polpar.permissao",
		"portadp.permissao",
		"pf.permissao",
		"sem.permissao"
	},
	["PaisanaFederal"] = {
		_config = {
			title = "P. Federal Folga",
			gtype = "job"
		},
		"paisanapf.permissao",
		"sem.permissao"
	},
	--------------------ROTA--------------------------------
	["SargentoRT"] = {
		_config = {
			title = "Sargento RT",
			gtype = "job"
		},
		"policia.permissao",
		"rotam.permissao",
		"polpar.permissao",
		"portadp.permissao",
		"soldesarg.arsenal",
		"sargentortm.servico",
		"sem.permissao"
	},
	["PaisanaSargentoRT"] = {
		_config = {
			title = "Sargento Folga",
			gtype = "job"
		},
		"paisanapolicia.permissao",
		"sargento.folga",
		"sem.permissao"
	},
	-- Tenete
	["TenenteRT"] = {
		_config = {
			title = "Tenente RT",
			gtype = "job"
		},
		"policia.permissao",
		"rotam.permissao",
		"polpar.permissao",
		"portadp.permissao",
		"tenenteecoronel.arsenal",
		"tenentertm.servico",
		"sem.permissao"
	},
	["PaisanaTenenteRT"] = {
		_config = {
			title = "Tenente Folga",
			gtype = "job"
		},
		"paisanapolicia.permissao",
		"tenente.folga",
		"sem.permissao"
	},
	-- Capitão
	["CapitaoRT"] = {
		_config = {
			title = "Capitao RT",
			gtype = "job"
		},
		"policia.permissao",
		"rotam.permissao",
		"polpar.permissao",
		"portadp.permissao",
		"capitaoecoronel.arsenal",
		"capitaortm.servico",
		"sem.permissao"
	},
	["PaisanaCapitaoRT"] = {
		_config = {
			title = "Capitao Folga",
			gtype = "job"
		},
		"paisanapolicia.permissao",
		"capitao.folga",
		"sem.permissao"
	},
	-- Ten. Coronel
	["TenCoronelRT"] = {
		_config = {
			title = "Ten. Coronel RT",
			gtype = "job"
		},
		"policia.permissao",
		"rotam.permissao",
		"polpar.permissao",
		"portadp.permissao",
		"tencoronelecoronel.arsenal",
		"tencoronelrtm.servico",
		"sem.permissao"
	},
	["PaisanaTenCoronelRT"] = {
		_config = {
			title = "T. Cel. Folga",
			gtype = "job"
		},
		"paisanapolicia.permissao",
		"tencoronel.folga",
		"sem.permissao"
	},
	-- Coronel
	["CoronelRT"] = {
		_config = {
			title = "Coronel RT",
			gtype = "job"
		},
		"liderpolicia.permissao",
		"policia.permissao",
		"polpar.permissao",
		"rotam.permissao",
		"portadp.permissao",
		"tenenteecoronel.arsenal",
		"coronelrtm.servico",
		"sem.permissao"
	},
	["PaisanaCoronelRT"] = {
		_config = {
			title = "Coronel Folga",
			gtype = "job"
		},
		"paisanapolicia.permissao",
		"coronel.folga",
		"sem.permissao"
	},
	-----------------------------------------------------
	-- Enfermeiro ---------------------------------------
	-----------------------------------------------------
	["Enfermeiro"] = {
		_config = {
			title = "Enfermeiro",
			gtype = "job"
		},
		"paramedico.permissao",
		"enfermeiro.servico",
		"painel.permissao",
		"polpar.permissao",
		"sem.permissao"
	}, 
	["PaisanaEnfermeiro"] = {
		_config = {
			title = "Enfermeiro Folga",
			gtype = "job"
		},
		"paisanaenfermeiro.permissao",
		"enfermeiro.folga",
		"sem.permissao"
	},
	-- Paramédico
	["Paramedico"] = {
		_config = {
			title = "Paramédico",
			gtype = "job"
		},
		"paramedico.permissao",
		"paramedico.servico",
		"polpar.permissao",
		"sem.permissao"
	}, 
	["PaisanaParamedico"] = {
		_config = {
			title = "Paramédico Folga",
			gtype = "job"
		},
		"paisanaparamedico.permissao",
		"paramedico.folga",
		"sem.permissao"
	},
	-- Médico
	["Medico"] = {
		_config = {
			title = "Médico",
			gtype = "job"
		},
		"paramedico.permissao",
		"medico.servico",
		"polpar.permissao",
		"sem.permissao"
	}, 
	["PaisanaMedico"] = {
		_config = {
			title = "Médico Folga",
			gtype = "job"
		},
		"paisanamedico.permissao",
		"medico.folga",
		"sem.permissao"
	},
	-- Diretor
	["Diretor"] = {
		_config = {
			title = "Diretor",
			gtype = "job"
		},
		"paramedico.permissao",
		"diretor.servico",
		"polpar.permissao",
		"sem.permissao"
	}, 
	["PaisanaDiretor"] = {
		_config = {
			title = "Diretor Folga",
			gtype = "job"
		},
		"diretor.folga",
		"sem.permissao"
	},
	-----------------------------------------------------
	["Mecanico"] = {
		_config = {
			title = "Mecanico",
			gtype = "job"
		},
		"mecanico.permissao",
		"reparo.permissao",
		"painel.permissao",
		"desmanche.permissao",
		"callmec.permissao",
		"sem.permissao"
	},
	["PaisanaMecanico"] = {
		_config = {
			title = "Mecanico Folga",
			gtype = "job"
		},
		"paisanamecanico.permissao"
	},
	----------------------------------------------
	["nomade"] = {
		_config = {
			title = "Nomade tuning",
			gtype = "job"
		},
		"mecanico.permissao",
		"nomade.permissao",
		"desmanche.permissao",
		"sem.permissao"
	},
	["Bronze"] = {
		_config = {
			title = "Bronze",
			gtype = "vip"
		},
		"Bronze.permissao"
	},
	["Prata"] = {
		_config = {
			title = "Prata",
			gtype = "vip"
		},
		"prata.permissao"
	},
	["Ouro"] = {
		_config = {
			title = "Ouro",
			gtype = "vip"
		},
		"ouro.permissao",
		"barcos.permissao",
		"mochila.permissao"
	},
	["Platina"] = {
		_config = {
			title = "Platina",
			gtype = "vip"
		},
		"barcos.permissao",
		"heli.permissao",
		"platina.permissao",
		"mochila.permissao"
	},
	["Black"] = {
		_config = {
			title = "Black",
			gtype = "vip"
		},
		"black.permissao",
		"mochila.permissao",
		"barcos.permissao",
		"heli.permissao"
	},
	["Esmeralda"] = {
		_config = {
			title = "Esmeralda",
			gtype = "vip"
		},
		"girafalis.permissao",
		"mochila.permissao",
		"barcos.permissao",
		"heli.permissao"
	},
	["Supreme"] = {
		_config = {
			title = "Supreme",
			gtype = "vip"
		},
		"chaves.permissao",
		"mochila.permissao",
		"barcos.permissao",
		"heli.permissao"
	},
	["Delta"] = {
		_config = {
			title = "Delta",
			gtype = "vip"
		},
		"seubarriga.permissao",
		"mochila.permissao",
		"barcos.permissao",
		"heli.permissao"
	},
	["milicia"] = { -- LAVAGEM
		_config = {
			title = "Milicia",
			gtype = "job"
		},
		"milicia.permissao",
		"lavagem.permissao",
		"ilegal.permissao"
	},
	["Bahamas"] = { -- LAVAGEM
		_config = {
			title = "Bahamas",
			gtype = "job"
		},
		"bahamas.permissao",
		"lavagem.permissao",
		"ilegal.permissao"
	},
	["azul"] = { -- meta
		_config = {
			title = "P.C.C",
			gtype = "job"
		},
		"pcc.permissao",
		"ilegal.permissao"
	},
	["amarelos"] = { -- ecstasy
		_config = {
			title = "Amarelos",
			gtype = "job"
		},
		"familiamonstro.permissao",
		"ilegal.permissao"
	},
	["laranjas"] = { --cocaina
		_config = {
			title = "T.C.P",
			gtype = "job"
		},
		"tcp.permissao",
		"ilegal.permissao"
	},
	["vermelho"] = { --maconha
		_config = {
			title = "C.V",
			gtype = "job"
		},
		"cv.permissao",
		"ilegal.permissao"
	},
	["verdes"] = { --lsd
	_config = {
		title = "A.D.A",
		gtype = "job"
	},
	"ada.permissao",
	"ilegal.permissao"
    },
	["Motoclub"] = { --MUNICAO
		_config = {
			title = "Motoclub",
			gtype = "job"
		},
		"motoclub.permissao",
		"municao.permissao",
		"desmanche.permissao",
		"ilegal.permissao"
	},
	["triade"] = { -- ARMAS
		_config = {
			title = "triade",
			gtype = "job"
		},
		"cali.permissao",
		"municao.permissao",
		"ilegal.permissao",
		"triade.permissao"
	},
	["Mecanicolider"] = {
		_config = {
			title = "Líder Mecânico",
			gtype = "job"
		},
		"mecanicolider.permissao"
	},
	["LiderHospital"] = {
		_config = {
			title = "LiderHospital",
			gtype = "job"
		},
		"liderparamedico.permissao",
		"sem.permissao"
	},
	["Newslider"] = {
		_config = {
			title = "Líder News",
			gtype = "job"
		},
		"lidernews.permissao",
		"sem.permissao"
	},
	["Motoclublider"] = { -- ARMAS
		_config = {
			title = "Líder Motoclub",
			gtype = "job"
			},
		"lidermotoclub.permissao",
		"motoclub.permissao",
		"ilegal.permissao"
	},
	["ADAlider"] = { -- MACONHA
		_config = {
			title = "Líder ADA",
			gtype = "job"
			},
		"liderada.permissao",
		"ada.permissao",
		"ilegal.permissao"
	},
	["CVlider"] = { -- COCAINA
		_config = {
			title = "Líder CV",
			gtype = "job"
			},
		"lidercv.permissao",
		"cv.permissao",
		"ilegal.permissao"
	},
	["TCPlider"] = { -- ECSTASY
		_config = {
			title = "Líder TCP",
			gtype = "job"
			},
		"lidertcp.permissao",
		"tcp.permissao",
		"ilegal.permissao"
	},
	["FMlider"] = { -- ECSTASY
		_config = {
			title = "Líder Familia Monstro",
			gtype = "job"
			},
		"liderfamiliamonstro.permissao",
		"familiamonstro.permissao",
		"ilegal.permissao"
	},
	["PCClider"] = { -- ECSTASY
		_config = {
			title = "Líder PCC",
			gtype = "job"
			},
		"liderpcc.permissao",
		"pcc.permissao",
		"ilegal.permissao"
	},
	["CosaNostraLider"] = {  -- ARMAS
		_config = {
			title = "Líder Cosa Nostra",
			gtype = "job"
			},
		"liderbratva.permissao",
		"bratva.permissao",
		"ilegal.permissao",
		"armavender.permissao"
	},
	["TequilalaLider"] = {  -- LAVAGEM
		_config = {
			title = "Líder Tequilala",
			gtype = "job"
			},
		"tequilala.permissao",
		"lavagem.permissao",
		"lidertequilala.permissao",
		"ilegal.permissao"
	},
	["Bahamaslider"] = {-- LAVAGEM
		_config = {
			title = "Líder Bahamas",
			gtype = "job"
			},
		"bahamas.permissao",
		"bahamaslider.permissao",
		"lavagem.permissao",
		"ilegal.permissao"
	},
	["Taxista"] = {
		_config = {
			title = "HorusTransportes",
			gtype = "job"
			},
		"taxista.permissao"
	},
	["Taxistalider"] = {
		_config = {
			title = "Liderhorus",
			gtype = "job"
			},
		"taxistalider.permissao"
	},
	["Concessionaria"] = {
		_config = {
			title = "Concessionaria",
			gtype = "conce"
		},
		"conce.permissao",
	},
------------------------------------------------------
------------------ FACÇÕES VIPS ----------------------
------------------------------------------------------
	["Cassino"] = { -- ARMAS
		_config = {
			title = "Cassino",
			gtype = "job"
			},
		"cassino.permissao",
		"ilegal.permissao"
	},
	["mafia"] = { -- ARMAS
		_config = {
			title = "Mafia",
			gtype = "job"
			},
		"carteldemedelin.permissao",
		"mafia.permissao",
		"ilegal.permissao",
		"armavender.permissao"
	},	
	["Mafialider"] = { -- ARMAS
		_config = {
			title = "MAFIA - Líder",
			gtype = "job"
			},
		"carteldemedelinlider.permissao",
		"carteldemedelin.permissao",
		"ilegal.permissao",
		"armavender.permissao"
	},
}

cfg.users = {
	[1] = { "Dono" },
}

cfg.selectors = {

}

return cfg