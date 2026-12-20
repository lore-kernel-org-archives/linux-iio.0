Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797780264;
	b=5QHhBnRD3fAxzqG06HQCK8QTlv27Y5x560z1TRMSVSaOLrCHszQX8Exd7bbSgHQMdPO7
	 G9hH6MdXtkeeM3gVI1Ha16/qPMYuAs+4dt8VcaZYL8D3SwnKpx21rpQkPj4KTPeVXhZ1E
	 ISAtnOY72SIFF8SdWjf+MZfMRCYxhtkUgw1fpHS7EXi+gAYBX+AguGcrfqHKBxht1iLgr
	 SZHHwCn/C2xtFdwkgwE/DL3xEb6leAaEBcsK6RMluf4xGQTsbQGXJsmD8pvE4iI47tTj2
	 t/AQbmumfiAiM/IbtlO61dAdKOjPWACYpTcaRKN70CN2sjaVVkO7oXe4KOaEVAgFioA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797780264;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=TriOyPpNg15wGGjaiEFF+YnSdMpm49haIOe5D75ytNE=;
	b=g1aAXz3czORhYL9tLhxBsKd1oZci97TMV12Fp8rB4I8y1yeg8J280STnNEHqfij/SXyb
	 yxtP0WQLvsOk3NjHGDA6qcAx0/gr3/jGgepCZoHmA8YbCROnzpunybYGC+BlzndUAkeM1
	 s92OW52USzj1NklfjFoDk2pTRdwsXaRFhbLaf6f6dxVuzdNQU3esiBy6zIka/NErR+3NF
	 pF+81zg18XgFIvh2iFR5WFPDjT/R36zHci3Jw5XiPPFlglydjqKfT9biCvgt8WF7Y1vBZ
	 ru6cg7xAbL/wsipLq1NAGHJhILsZaYiRDx/sRi1+DwUdFV8xmY5MzOpPAQ0jg1I9Hmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=VBbBP5if;
	arc=none smtp.remote-ip=109.224.244.123
Received: from mail-244123.protonmail.ch (unknown [109.224.244.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6D3D606A325
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 15:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6D3D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=VBbBP5if
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797780262; x=1798039462;
	bh=TriOyPpNg15wGGjaiEFF+YnSdMpm49haIOe5D75ytNE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=VBbBP5ifZwy/KLKFenst5QsUdl4114EXSHC6u3C7fUZVZnrvIYZXqaN1vm6WteOFg
	 fz1B1z3bFuO4zyUR0GpgFNe3OUhSjb0hqQ+F6HVT90XLSxGCZ3GM1yQXDKEcbpsIXd
	 26vN5C7zGC3/eP4PJ0R6oucJTSoo1D/CowwvafI6Oil66kKL/XH2Yqan+HiWeDY/xE
	 AKVLSNMiGgRS+IP6tuKojvV4BlQ5ARrc+pJBotsOGkM1higjMJJUWLvQmlAXrhSBFM
	 3iEr6ZIfOIU6dGV+G83pb/WVev/EPgJlHRQ9khXmWo3Y35ApYaxaLMfhAMyojzv3pR
	 j0pREi42xbjiw==
Date: Sun, 20 Dec 2026 15:24:14 +0000
To: Jonathan Cameron <jic23@kernel.org>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>, David Lechner <dlechner@baylibre.com>, =?utf-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Zhiyong Tao <zhiyong.tao@mediatek.com>, linux-iio@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 3/4] iio: adc: mt6577_auxadc: convert driver to modern APIs
Message-ID: <Biipqfs19eKDlLpQe4s04uCltEVR0mt8w7GH4qoFKiE_2dGoxUWCcOPgPgyD_JKYcphoReUy97Prla6bsQHjrHZmgw0Oy8gsOt27Z-gqDbg=@protonmail.com>
In-Reply-To: <20261220151525.30f92d68@jic23-hlaptop>
References: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com> <20261219-6768-adc-v1-3-6f05e5eb6d37@protonmail.com> <20261220151525.30f92d68@jic23-hlaptop>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: ee7bee1ded15fb135bd093757a4c72a67f099191
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Jonathan,

On Sunday, December 20th, 2026 at 5:15 PM, Jonathan Cameron <jic23@kernel.o=
rg> wrote:

> On Sat, 19 Dec 2026 17:04:59 +0200
> Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org> wro=
te:
>=20
> > From: Roman Vivchar <rva333@protonmail.com>
> >
> > This driver already partially uses devm_* APIs, except the mutex, which
> > is initialized with mutex_init() and never destroyed. Replace it with
> > devm_mutex_init for additional debugging features. Also replace manual
> > locking with guard() macro to get rid of goto and return error in-place=
.
> > Finally, replace &pdev->dev boilerplate with local 'dev' variable.
> >
> > Signed-off-by: Roman Vivchar <rva333@protonmail.com>
>=20
> There seem to be several different types of change in here.
> Generally for that we would break them up into individual patches with
> one per type of change.
>
> Here that would be one for the guard() usage + refactoring that enables
> and one for the local variable dev.  Fine to role the devm_mutex_init()
> into that second one to reduce churn.

This driver looks pretty small to split refactoring. If you prefer
separate patches anyway, I'll split this into (1) guard() and
(2) devm_mutex_init() + dev variable.

Best regards,
Roman
