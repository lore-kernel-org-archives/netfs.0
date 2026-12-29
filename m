Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.233.34.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798582448;
	b=UThUrKpoQ4R0QIYmdoRaO32ilLafH9IBlDoKiTXIXsyLV/qdjrAjjs/XKJLEsDwu/8Kf
	 8erQcZoDsGpAGRQrnPwU48FGhtFp6JeX3Ny+8aRHsrtkG2Q52jVOFKrac/BXjLtP6e+vf
	 8R+aAIkr28ENAguTEwGtollyErCgHM4ddLked5U8eolCJZNaf1kC2TmiXea9q6k6CLXl/
	 OD40f4QryFeGD9Y9u0gtMhOnzTLBL2+4ZQM1JCMbWHZiiR0ajf0klkrBsgf5eM4OEMEJe
	 h8+5s2+acHwvDLpWUZpIEPesHAhoRQyDuNOqj/7KsJ1vodv4BCrINZHBsbiNxk+qc5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798582448;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-CM-Envelope:
	 X-Soverin-Id:Mime-Version:Date:Content-Type:Content-Transfer-Encoding:
	 Message-ID:From:Subject:To:Cc:In-Reply-To:References:X-Priority:
	 X-Spampanel-Class;
	bh=eCheD40V9fn50PfacjtsqiNhRZ8YApTlcPQFhXp18Gg=;
	b=NZdmXegv3cEeU1XX/kmSe2Rklk9tfQ4cdQd47QKS1LHv1H9VDQhDslOMSXW8hH21vj5w
	 lYr3tpqcsSEPD8X/A9ajJjYP9YIRgEPkEXwCcjfEREYqhEP4iqkcvg3iK6+1xnujktQEk
	 G+cXyeVaK91cRCjJF+BJE89DZ8fUGvbKP5HfyC8m0EzGSue6PxL7YD/9HJzvupDQ9NOOH
	 acsQ5NjuO1Cs8YRnYUM00qmVRiYQP7f93W2T92H7jgBzNPzBRt6Km7XHV65VAfQuNav+x
	 FtJm2gqP+ZFc14z4f3Y7jIuPlWshXxrCOL+KxBppVf4H+Hw2YeL7Ov6P0F0afFmhBDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tenbrinkmeijs.com;
	spf=pass smtp.mailfrom=tenbrinkmeijs.com;
	dkim=pass header.d=tenbrinkmeijs.com header.i=@tenbrinkmeijs.com header.a=rsa-sha256 header.s=soverin1 header.b=nZaBv4PV;
	arc=none smtp.remote-ip=185.233.34.150
Received: from dane.soverin.net (dane.soverin.net [185.233.34.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A3A606A31F
	for <netfs@lists.linux.dev>; Tue, 29 Dec 2026 22:14:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2A3A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tenbrinkmeijs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tenbrinkmeijs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tenbrinkmeijs.com header.i=@tenbrinkmeijs.com header.a=rsa-sha256 header.s=soverin1 header.b=nZaBv4PV
Received: from mail.mijndomein.nl (c02cst-smtp-md01.int.sover.in [10.102.10.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by dane.soverin.net (Postfix) with ESMTPS id 4jzSCq29L9zw8p
	for <netfs@lists.linux.dev>; Tue, 29 Dec 2026 22:13:59 +0000 (UTC)
Received: from mail.mijndomein.nl (mail.mijndomein.nl [10.102.10.154]) by mijndomein.nl (Postfix) with ESMTPSA id 4jzSCq0kjtz1DW3;
	Tue, 29 Dec 2026 22:13:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tenbrinkmeijs.com;
	s=soverin1; t=1798582439;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eCheD40V9fn50PfacjtsqiNhRZ8YApTlcPQFhXp18Gg=;
	b=nZaBv4PVk45w/TMjXGRwjfBsB0COXNykX7kpweiAIho9fQf0gtwBkkmlkq7zv3ONgyMqqp
	HLbrbhbW3cCQ4OWJW0kKYBU14wI7Ybwv9TysMn2p/OsKtLnBEtaQkogXgTIDrUb88P4tmN
	vCgd6kApwffRUgT1ELDhlkBDORsSGW1ypxmwNaep8cR+Hei04zJd00IW/bROTsBeNpU72g
	1D7MwfaRM4eEILhPm1eJFN+lvSf3OgVVaiiw6ZbpMAMYZvehk3FEFm1jiVaubI5sbPnGtj
	ca6MgpI3+UUYLQdxftUzMGuO/3hnSce4MEecyicE2LBOc6Me45mbQwyYVUbwTg==
X-CM-Envelope: MS4xfHkQWT996DeyXSDyxSDLOKwN94k0SR6VazYSH/pZv8DT17g5+zsQoBcLGBEQYxsYYkymSMAvpM0GfWhsUzoZN+GK8xEA6rtjiC7dazF1gcR7QfmS5Bhv 9jwstU6tWPfqPEQIy/KVuXb60orQZFrh9FtJiemIEyjCDldFNskml5xmpb6H/czHct7h+JuIzzTYto2qKfIYnKEwQtDzleMD0pwh2kSi/OUFGmZ5hE7IYhOi CU7i6aSAbNSy5jC4cdIl5OXE0CrheNOLRC69ma6XBCzuvEKIrgS5APeFuB7LYp0OWwim9eDuz7fjyTrnblhFqVwbFV7GccyMj0iFCprmG3drVjdvojXMyTc4 eF1Lpy3DERmczWn0w3KA3mCaKGNDHC/mWJWP9WpKeNnAWrcLq+7sJTnv9HFsCmcQqF0DPCiRSU/gdZ92/4VbYxRJodPQFz5qw3KUDE4J96XodI394T+1z1Av wWIbUBfoz8HTafMw49Z+EM7eur3k3lwx4RysoRXQTpOXv0n+atWqfcq04pE=
X-Soverin-Id: 01a2c3de-0c58-7c42-8956-47d2fdf1b46f
X-Mailing-List: netfs@lists.linux.dev
List-Id: <netfs.lists.linux.dev>
List-Post: <mailto:netfs@lists.linux.dev>
List-Help: <mailto:netfs+help@lists.linux.dev>
List-Subscribe: <mailto:netfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:netfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:netfs+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Date: Tue, 29 Dec 2026 22:13:59 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Message-ID: <23d460906993f9acc5b8cccb15b21227@email.mijndomein.nl>
From: tip@tenbrinkmeijs.com
Subject: RE: [PATCH] smb: client: raise netfs zero_point when server EOF
 grows
To: "Zong Cao" <zong.carry@gmail.com>
Cc: "Paulo Alcantara" <pc@manguebit.org>, "Namjae Jeon"
 <linkinjeon@kernel.org>, "Ronnie Sahlberg" <ronniesahlberg@gmail.com>,
 "Shyam Prasad N" <sprasad@microsoft.com>, "Tom Talpey" <tom@talpey.com>,
 "Bharath SM" <bharathsm@microsoft.com>, linux-cifs@vger.kernel.org, "David
 Howells" <dhowells@redhat.com>, netfs@lists.linux.dev, "Peter Graham"
 <petegeeg@gmail.com>
In-Reply-To: <20261229114345.695032-1-zong.carry@gmail.com>
References: <20261229114345.695032-1-zong.carry@gmail.com>
X-Priority: 3 (Normal)
X-Spampanel-Class: ham

Zong Cao wrote:=0A> Raise zero_point to cf_eof in cifs_fattr_to_inode() w=
hen=0A> !from_readdir and cf_eof exceeds the current zero_point.=0A=0AHi,=
=0A=0AI believe this patch also covers an even simpler situation that cau=
ses zeros to be read, which is the one that I ran into:=0A=0AAgain ksmbd =
with cache=3Dstrict, $A and $B same share mounted twice with -o noshareso=
ck.=0A=0A```=0Atouch $A/f                 # A creates an empty file=0Als =
$B                      # B caches the size, 0=0Aecho hello world >> $A/f=
   # A adds 12 bytes=0Aod -c $B/f                 # B gets 12 zero bytes =
and no error=0A```=0A=0ASo here B only does a directory listing, no disco=
nnect needed. If B opens the file again, it gets the right bytes. But if =
it reads the same open file, it continues to read zeros. Note that the re=
ads by B need to fall within the cache time after the ls (actimeo, 1 seco=
nd by default).=0A=0AFurthermore, I used an AI assistant to bisect (it's =
indeed 3ee1a1fc3981) and run tests with ksmbd and default mount options, =
on 7.4.0, on 7.4.0 with your patch, and on 6.9.8 (from before 3ee1a1fc398=
1).=0A=0AWithout a reconnect, 7.4.0 returns zeros in all of these. With y=
our patch, and on 6.9.8, they are all right:=0A=0A- The four commands.=0A=
- The same, but read with sendfile().=0A- B had already read the file bef=
ore it grew.=0A- B keeps the file open and reads it again 3 seconds later=
.=0A=0AAfter a reconnect, when the file grew while the client was disconn=
ected:=0A=0A- Reading a file that stayed open, before any new open: stops=
 at the old size on all three.=0A- New open, file was empty before: zeros=
 on 7.4.0, right with your patch, old size on 6.9.8.=0A- New open, client=
 had already read the old contents: ends in zeros on 7.4.0 and also with =
your patch, old size on 6.9.8.=0A=0AOne note about the second point from =
Sashiko: Reads on an existing handle after a reconnect: these are indeed =
not fixed (the first case above). But 6.9.8 does the same, so that proble=
m is older than 3ee1a1fc3981.=0A=0AHope this helps!=0A=0ATip
