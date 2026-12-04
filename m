Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.12.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796394758;
	b=sjRc42s/vfQE3R+j86AN3bobIBGaFsX6gJlW5O9kodor8Z2sZEwo4RC0pWLR8Xct0wcn
	 zN9JexgRF4OkKy1Eeo5fZLKfju3oqzRSAgDuoGu5oIwubYzvcBm+eBI3C1GVO6FmxT18D
	 kGpvnZiIYH15RhPU3cKCZevdtWBJDdomjY/MfdiP7EdroCenhH5PrQE28jW7rb/GAdBMT
	 kfwWcL0zKBFZ+6a8HE6V0uVkffA24XllEOvcQF7tgdxt/bRhpV0jPX8OJzlUZLVRV3bGD
	 2o20jqfc8VuqvWA7FQ88HYXGXs/egovrmKbZOPavKA/8SZ9k1yrhsRdbxnuSZ7wrS9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394758;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=2QzEudw3huj6yL/CnY9Pms9kFCRSoR9a1s5hKPt3E7M=;
	b=C00X8jnVY1ZLHEOCrqNUcywKhPK4v3bcojveMN2Lwo/LIoO/VJqjbNMMskRmUR8baJKx
	 OL4ZJYdKKyFQT3Y4F+pUEEjLuw1ZtyeQCo4oPCArCrzibBExjTZvl3obwCPqLW4LvrzL0
	 NAv3y5jyvvKq4+/IVQl8/5RX3R+pYcWFalQUaUrDL7LX/rIOSJv3zmEcx9nkIdLOEr1tL
	 ii39qNntHkme5kpEfrt6H0ao7Bb/m3f/pG8i+n+rkl79tuyPg3B77t1g+8WEeoSC+4X41
	 DEyc3DUXIEamNuWQUMU/fKhPR9805jTcg8Jta8qtwnde26F4Fm16Ck/uhfP+A6qwJ2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=o4xbO7Wn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.12.34
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azolkn19011034.outbound.protection.outlook.com [52.103.12.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0ED7606A32C
	for <netfs@lists.linux.dev>; Fri,  4 Dec 2026 14:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0ED7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=o4xbO7Wn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CiXQLLZOYsl/8vdAPNAS+w7q280hIQ+ZdgZRjd1cnXIgkADXg7yPMQC7Ej0+iMn/gQ4RV/GXhp+1b5ybQeZ9mAPLTDqU1aTA0TyzW7UCZiGGKET/4zeRlLP8FEdssS7B1kpQNb04iu3bKCkoU1QQ1Ilha5KdzMvnXKj7YkdTAyy0vyl6dTyM1/LySXTLmgT9fqVa7kG5/Qm6F4pw/zDur4L6FTqvQY4SwqGwXR/yQ8zUBaPC5llDAghBj1Kk12CqU+c5iwEJOhlNrK/6wbBj3p3WJttbvwS6hokQ4T5+KTGvCRzJ16YYLSuiuqC0O3IDBXbrK20r3C4tl2mgOgEvQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=2QzEudw3huj6yL/CnY9Pms9kFCRSoR9a1s5hKPt3E7M=;
 b=XhTWbEklI54l0SRlnfUKoePobEx1JMsARdOP3IV7+YWfoRzqJsTTeO1NajwGLlSBqUi930J54IPT0o4BV5Ehu8ebgkFKxRq0WprvvyRQq3B+7/0a+8VSRam8daM4R2bxsBIXMSRyGoQAz5sxWyc0auCc8JKT3f9ssl9C3ZnM+c0EwdwI866aDcHcvKHSGArYJA88YyU1KrGFySUBaH162LtnhiVbaiBtZGLYokkrUbdEEptX/MWSBs7PzYXBuE33E0qJ/IcsiqZ2a/eJnKS0H5ubbUq5SANczBT0kLjOtzL4Bm9Bu2YMxC7/tVN3jTTG2QzFlwLC2PQmF3AWR5hciw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2QzEudw3huj6yL/CnY9Pms9kFCRSoR9a1s5hKPt3E7M=;
 b=o4xbO7Wnh5YUevr/qmYq5Q0UhFZ3NaQ3GsNF8iu0PdovHwe7xmZ3/2gF64HN9+Q1jijYrRdNEsJ2ra+2FrEGsahwbYVkpXt+SXDzk0cVCWzEtyoLILqHbxAnDHgK3vxJQxUTmjPXJ0d0f9nk3uu0DQpd7w4EpK6VHUK8tKj+NmShxr22fG7fuEENVogUa2MJyszwzI1KWZL0mlFXIDvZYLsTuDJfwunyVPOhOIYg2Ug6SDPkeJk9D+CGf36HmpbeifqYZxrngRWzcP3Sf9PCiR1YSfA95KefgyesMgqn1gYx+3tNL988VxehnGpAKA3F8If4ymHCk6MtGerTgX6hsg==
Received: from CH3PR05MB10228.namprd05.prod.outlook.com
 (2603:10b6:610:15e::17) by DS2PR05MB999404.namprd05.prod.outlook.com
 (2603:10b6:8:4a8::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 14:32:35 +0000
Received: from CH3PR05MB10228.namprd05.prod.outlook.com
 ([fe80::ea4:7c5a:928f:20cd]) by CH3PR05MB10228.namprd05.prod.outlook.com
 ([fe80::ea4:7c5a:928f:20cd%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 14:32:35 +0000
From: =?UTF-8?q?=E7=8E=8B=E5=AE=87=E5=93=B2?= <wyz091105@outlook.com>
To: dhowells@redhat.com
Cc: pc@manguebit.org,
	netfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	=?UTF-8?q?=E7=8E=8B=E5=AE=87=E5=93=B2?= <wyz091105@outlook.com>,
	stable@vger.kernel.org
Subject: [PATCH] netfs: Fix NULL ->prepare_read() call in read-retry allocation
Date: Fri,  4 Dec 2026 22:32:10 +0800
Message-ID:
 <CH3PR05MB102289C0528C90E4DA97E67C4A44A2@CH3PR05MB10228.namprd05.prod.outlook.com>
X-Mailer: git-send-email 2.43.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TPYP295CA0023.TWNP295.PROD.OUTLOOK.COM (2603:1096:7d0:a::7)
 To CH3PR05MB10228.namprd05.prod.outlook.com (2603:10b6:610:15e::17)
X-Microsoft-Original-Message-ID:
 <20261204143210.30630-1-wyz091105@outlook.com>
X-Mailing-List: netfs@lists.linux.dev
List-Id: <netfs.lists.linux.dev>
List-Post: <mailto:netfs@lists.linux.dev>
List-Help: <mailto:netfs+help@lists.linux.dev>
List-Subscribe: <mailto:netfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:netfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:netfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PR05MB10228:EE_|DS2PR05MB999404:EE_
X-MS-Office365-Filtering-Correlation-Id: 456dcad2-b42a-4353-f2ed-08df5213706d
X-MS-Exchange-SLBlob-MailProps:
	5fu/r660v9Mj6U6kz+12O9pZy2TuKGHDj596K7EXqkyw0z53sAFn5yiI0TBULgnkQ5L6/xqnyDB8oJGAnR6Z+b50IHEBkZKCWFwRK5yhRRoiOVghirkis5q44Hm2Vj+1R1nFk/jWgqao9tbjzOtyh4YjDKV8otUz68INEUgGeCi/1Xo3ESkPRYVaF+8JJkJ3b0IwSGqSu3TPKwueFjT3GzWoVscXmVyqZuu9P6K+GQh7nS4cr4R951gtv2YLp9b2ValNqbLATCUdYBsOVErek0QaaWjm3RgWygNNmk98ntuaZ1GcDKc1uj7VU1XEz46syYMcPQ6JnoTXHihWunrLYWl/ZKpHOED/cLkjbjfzCH8zgaPK/j/i5AjjboEWNJbHqlMavwY9zp1h06aam748UensRZ9w8irtd5Z+QPzs0rzNtj8nj2hIk/uiGO4/04yiojGtPkkeVoWirBc75OWDI6GTact30yj3gtqK/+kGJGPEXDDqfNw86q/h6ESGdjbLyLVdKHacVrGVmYv6nQKIC7hgZ+ehYEgAMp5SIpoBPTDxVS3Sf0K4LLP2r7asLB8K4+FzowvmMFY9OaUcPGP3YwE9z4qiOqcPK81jdgLB1Aor/hSB9eU2Yw4lZZc3ZfW68kfIxV/V2UDxnuNMxuul+9KvcywoUbwO1I7/vwd6nayed1mYqAyOGLFmHmG9wgABPRnQ5kJ8qH6rob/4xltK5eiLRAKiL09pYov64FgVad8=
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|6090799003|24071999003|22091999003|19101099003|260925184616899003|15080799012|23021999003|4140399003|4040399003|39105399006|5072599009|19110799012|20031999006|8060799015|5062599005|24121999003|3412199025|26104999009|440099028|261005200801699003|26121999007|3430499035|261007181701699018|11120399003|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?SkEzSUJrMVRUZmhBdkxYRWd4MzZqbk5Zdm1UaGNCV3BDUit5b2tGNjU2enRs?=
 =?utf-8?B?M1lXZFFVc3JaL2tnQlMrZkJYYVJSbll0S29EOFNrVnpTZHdDc3NsYllvSFB0?=
 =?utf-8?B?TDlNbE1mREprcUVkbGN6TUZ5THlhbTBYQjJIVTFjNjlaMWtOOWlEOVlmTUJa?=
 =?utf-8?B?VklBYmsvT3hVQ2d3Mmx6cXhmek9sK043RGd6blVVTjNOK3RQMGxkUkY2THMw?=
 =?utf-8?B?akV0b3hhd3ZQbDZ2di80SUsvbmlpbitjTDJ3TlN6blgySFZzeFIyTGJCWEhy?=
 =?utf-8?B?TUs5SCt4QUtXZ1Y2TUpuVENGN3pCQlZybXFYd2RGNHRRaEV5KzRHcGlMSjM0?=
 =?utf-8?B?T3ZxeTZ6VUNVNlNTV0RTSDV3S1hvcTBEVFhwM29vRWdNdHVUVUEvbGI3Z3ll?=
 =?utf-8?B?cno1ME1KMEI2cEFLMWFrVExYb0tFMndEYjU0U0g5SGkvYWxaVms0U3NUKysr?=
 =?utf-8?B?THYzZktWNUo2YnhZMDhUTWNXWjJ3TEZEcTJEVGFLbGQydEl4aXUranZoT0JB?=
 =?utf-8?B?Y3JtanBXeVdqV3Z1K2k4VDErZTB2NUREczNpMzhtNnl2NUhsc3IyODJoNGZr?=
 =?utf-8?B?Y1NRNkdGcVFQaFRHeHBpUi8zWHc4anl3dzlCWm5lblpVc2hoMjNoSVo3Q2xR?=
 =?utf-8?B?aWp1b1JUWjRJcXlQUkZrVW12MUhhTWE1Tk12Mm4vUTduQ0UwQVJDay9Ra2FY?=
 =?utf-8?B?bzQ5b0pZOUxScU52ZjM5bjBGa2xJYWlNOHVDZGZXMGNadWZQTFg1dDc0ZFFr?=
 =?utf-8?B?c0U1YzBKQ3VLQWRLdi8xdm1RMXBMSlYyck5pU3hvSVFMY0ZLdks4eVRCUW1O?=
 =?utf-8?B?RnNMWEhkMVJMZTI1RzFWTGtGSjlxNlNKUWt4Qk1JL2FTSk9TSkxJUmFvaEJi?=
 =?utf-8?B?OFpvdHVKK21Ca1oyWW9ITnc1QWJOSm1qSlVEd05lK3prWXppK3dDbXZBNGRB?=
 =?utf-8?B?UGVORXYwT2o4TWdFK3BJaEhBZ0JRWmZtWFlZb09VMlV0NHJNeUtlRStSejNv?=
 =?utf-8?B?VmVQaXl2YS9zT1lTSXd2OGQ4TFVVZ3V3R0QwcjAwTFYreU81aDJSZUFIT1VY?=
 =?utf-8?B?WnF5dUplVmp5OThtZFhGK2d1YXlQeDBJQzl1V092TG9rTW1IY2t6cXNKajFz?=
 =?utf-8?B?WFd2YTczZFM5dndkcVIrWTZ6enZmQjBNYVp1K2N2U2pCblowOERyT2VFZ2Uz?=
 =?utf-8?B?a0o4VXU3YTdaQ21yQVFCQk9jVU9STFJvYmhwWXpaaVhXVjFPQ290bE1nd1RS?=
 =?utf-8?B?U1lwRjM4WWVrYmllQUE4QVlrcGpJczk5UTlkZjcrSHNLblNINUVMUHdUUW5q?=
 =?utf-8?B?WmVhZkYwKzRtTGVDeldTanE1WVNHV2ZjNmZGcTRud2h4bWl0eHNpSklhMDlC?=
 =?utf-8?B?ZVpad1h2TVVzRjRTY2tpYWh1Qisvd3lCMm44N2l6b1h2RXBlOE8zSS9CWElW?=
 =?utf-8?B?dXMyRWE5SkYvZkphb1I4YXVBQzVmZitCeTJIbU9aTERXM3FadEphODdMTlJR?=
 =?utf-8?B?SU9ZSXdjYWZUam8wOXlrTFBkWDR0YmcxQlE4Y3JCRjI2ZUdMMVpGZ2J1OGpv?=
 =?utf-8?B?dHVHcTNIWENhRTMvNDJpTlk2dUFVTW9PT1c5VkxGSTQyeG9lcnZ5NkVMNkky?=
 =?utf-8?Q?GZL8MW48LvGWpnAO2EuWrq+nKMYICpTwXz2hQWeL7gCU=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bnNBVlRnYldWME5wK3l5UVdIYjJFUHo2MnF1dzExWWlVa3BFNndwTXdvMWQw?=
 =?utf-8?B?LzQ1SXAxNjNMRFcrd20xU2lmYnVTTEd6eGk1L21jbms1am4ybzdUZXVFRDZZ?=
 =?utf-8?B?N1VYNFQwUjYvWWEzVktMQXJPZ296T0VQb3ZnczVabG9XRDE4dWwrQTIwbGtP?=
 =?utf-8?B?ZXpucER1WjJhWXdUdGpYdi9rYnQwV2FpMUVlZ0dJMEFjYnFJQ3Azc3JSbTg4?=
 =?utf-8?B?ODFySzdkT2ZaSVl4Y2J5ZmFsc0NOOHE5enVlcHhJclJCMlQrRnpQbXZVYUNR?=
 =?utf-8?B?bnd0NFgvWi9WWkhjbmk0dXBpc3FJOW5BQlJFaUYyVjBPMnl0elVjUXplejA5?=
 =?utf-8?B?VkREREVLYTUyZWx3MlJMRm9lVlJaTTc4UmtTM2pvYkVJL0x0RGxGdEFHemhk?=
 =?utf-8?B?SkJXdjVqZEd0RmE1d0ppWjhvbHlWaHNhTDhNN0dxRkEzOUw3bUVZZHEyaHJJ?=
 =?utf-8?B?SWFnMFRSM0lzZ3NCSVhDZnY1SWJBcWswdkFkUURWZHJMbVhzZlk2TGdVNXNt?=
 =?utf-8?B?TUVwTTRoTnJ4dzhsb2VMNDJHZzZ0aVkxeGRxck5tZ0JEVmxCWktMNHVXM1Ri?=
 =?utf-8?B?ejdhUjJrN0VxaVNKOUxNV0JzUnJWVWIwSWJFZFNuK1FoY2tTUFpDQXRJUnhC?=
 =?utf-8?B?KzhqeDBTd0JxcmhmaUpRSlhLM2N5VVVHMlJMdHF1ZGpQZjlaazQ4RXBCdXor?=
 =?utf-8?B?M1ltc2U2aC9jd2RvdVZkQXVFamNBR0ZhQmxBMkE5WUJSRjdoS0UwVXBSdUVR?=
 =?utf-8?B?cUZVZHhRc0h0Z0h3bUJPZjFkSmgvQjQwT0U1b2xtZUNDc08rZ3d4bHIyUEVH?=
 =?utf-8?B?bGNNaGxWb3FBT1RMY1dvZ3NoQlhPbUhxRldGS1kvMXJyS1pTeVc2dVNLazZU?=
 =?utf-8?B?aVZQUktpeFluS1dueUJteUtPMml6NnpuNzA0dmQrNWZpK0luMlNwd3NNcHlF?=
 =?utf-8?B?eHNlYi91bytJVTlzMWxKWFlnSWRzekFESm5vZXRucDNOblFoekJrck92UXZu?=
 =?utf-8?B?WEJ0V0l3VnBzUkQwRkc1U2RhcXZ6MDNOTHdwZk5vQUNCbzEvdit6KzNyWXZH?=
 =?utf-8?B?TFpRUHZLS2VoMGtpZW5hZ3ZjWTQ1RlJkRm1PclZ1Zzl1Rm5JUnMzMEhzbmhB?=
 =?utf-8?B?MCtsZFQ1TDNLWEI5K2lkVklOMUNrM2VUdlgzV0ozOVM2TXc1VzlLZTJzRDJZ?=
 =?utf-8?B?b3oyWFVNMEpMbWxySUJWWGs5d2pVT0VpeUM5UmlZSzhyckhkaU94VDNQcWwx?=
 =?utf-8?B?ZUZKZ29wRjJ0K05YZE15N3o1eElQeUlhUStFNy82bGdxVkFRNkppQUdwUHJ6?=
 =?utf-8?B?OGRvdjg1dzVBckxPblZIdVgxS0dLNENzSUxGQWJjczF4Mkk1eGhKZ1hrdjlD?=
 =?utf-8?B?Z21pV3B2bUFpc0Z5T09KTTM4ZDRDL1dzaWZHTlhlK3VpaTRMOVFFbGorQ0VM?=
 =?utf-8?B?eWNuZ3ZGd3F2V05GLzNiYUVkOHVxVTlyV1I5R1VKVllDNlpUQVA2bkp4cGQ4?=
 =?utf-8?B?RXRuTTFRVmxXZ0lqeVpXaDY3MmZiSEhkNFFRakc1QjBPQTNXdEhCS3JmYnpm?=
 =?utf-8?B?MGlsY3JNd2Z6aVBMN0JTbys4S1pJM1I1S0F5ZEJVWmRVeFFRY1RlWmwyNUpX?=
 =?utf-8?B?cGV0dUFjbFJFWk9hcTY4Q2hFK1VORWRXUFlCQ2hyVVRzUFluNHdhUEZKdTQ1?=
 =?utf-8?B?WGZ0aTFsL3h5bTV5RDk3Z1NlUGF2NlFOZ2hRT0YzcjVHeDdFckg4NmdUQUx5?=
 =?utf-8?B?SXViVHU5ZlNHZlRMVTZkNTZFZjFRWEQxUWh1bS9uNVBtOUI4eVJYR3orYTF5?=
 =?utf-8?B?MllhOFYzS0tKNms4Y2NMOFZ1Z3FzZmZDQll1QzBnVTIwUzByODFzV2Ewa3k0?=
 =?utf-8?Q?aP1U2WRYh+koy?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 456dcad2-b42a-4353-f2ed-08df5213706d
X-MS-Exchange-CrossTenant-AuthSource: CH3PR05MB10228.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 14:32:35.6962
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR05MB999404

netfs_retry_read_subrequests() treats ->prepare_read() as optional in the
renegotiation loop, but calls it unconditionally when the retry has to
allocate additional subrequests for the remaining range.  Filesystems such
as 9p, AFS and NFS do not provide ->prepare_read(), and
Documentation/filesystems/netfs_library.rst documents the callback as
optional, so a retry that runs with an active cache and a range larger than
the remaining subrequests calls a NULL function pointer.

Guard the allocation path the same way as the renegotiation path: skip the
callback when the filesystem does not provide it and keep the error value
zero so the retry proceeds with the negotiated stream limits.

Found with smatch and confirmed by reading the call sites and the netfs
documentation.  The change was prepared with an AI coding assistant and
compile-tested with W=1.  No runtime reproducer was produced: it needs a
netfs filesystem without ->prepare_read() (9p/AFS/NFS) with an active
fscache cache and a retry that outgrows the existing subrequests.

Fixes: e2d46f2ec332 ("netfs: Change the read result collector to only use one work item")
Cc: stable@vger.kernel.org
Signed-off-by: 王宇哲 <wyz091105@outlook.com>
---
 fs/netfs/read_retry.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/netfs/read_retry.c b/fs/netfs/read_retry.c
index bfaaebe..0147931 100644
--- a/fs/netfs/read_retry.c
+++ b/fs/netfs/read_retry.c
@@ -225,7 +225,9 @@ static void netfs_retry_read_subrequests(struct netfs_io_request *rreq)
 				part = netfs_limit_iter(&source, 0, part, stream->sreq_max_segs);
 
 			netfs_stat(&netfs_n_rh_download);
-			ret = rreq->netfs_ops->prepare_read(subreq);
+			ret = 0;
+			if (rreq->netfs_ops->prepare_read)
+				ret = rreq->netfs_ops->prepare_read(subreq);
 			if (ret < 0) {
 				subreq->error = ret;
 				trace_netfs_sreq(subreq, netfs_sreq_trace_reprep_failed);
-- 
2.43.0

