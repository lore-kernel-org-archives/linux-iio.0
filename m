Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797780830;
	b=X06qSI+ijar/zBdH0+swFuE2euWOl6X7E2viDm8CTIH3swgls2hWx/b0dkJgbdPHtXVI
	 ApVRwObKliJ2Hf6381C7oDCejQWWdFtJd0qWMpxNavTWkip7nZz3zH7six0yW6kEAMHP8
	 COt7Oh4ZAXaqRxDDcURPlAGIKJ6IK64jXLa7TutW9RXt+yi56zk8j1Uw1gK80m99i1eo9
	 hl6aqTzcpD01kn/Vp2W2z1RgOtTxv8169xCdUqzImlgi+kUmB/JWj/1vnoglC5G80L2pA
	 DeDgV5fldSkKfmLhTmwBDkDyWKwzJpgWqJgolbFPoJl2S8tilvWcKQUNTr+jYdL/GTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797780830;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=z8HcwM/k5RGtihBdB5udQjjQb/SA9mwqVFSOKS4m9Y4=;
	b=11E8rsAcDOBeWKtMZEuQt0WjvXyTQ5/BftunhORNyEaDQ56yZVTAH22zUyNwLscshZcS
	 MMIcgZ4sQn4uFDsBMgKxedGWrGsuGGZ0htbIpS2QdWVG9ABLeyS6w1NcyTYHmLk/fDZPo
	 IFX368MMSSyeX0Q+OB0Y7/qGnEzQrxjFs/KAdbEuo1/neSOfZJNHa9BGKNe0EdnGSfLsd
	 tQJrxigv3xIBiP3zf974cRY4TganmxDdZ4XDALXAoEQSd5r+SN6c4Wahv22dUe2ULAetv
	 NEgY9WYp4ojC2ZgmBxQ3nfE7RQ6Ljlz4JZQcmKw4HNDiGIp8kcUqTiWK3zHYXQFvZxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=VWuqyVPc;
	arc=none smtp.remote-ip=185.70.43.103
Received: from mail-43103.protonmail.ch (mail-43103.protonmail.ch [185.70.43.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6877D606A325
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 15:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6877D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=VWuqyVPc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797780827; x=1798040027;
	bh=z8HcwM/k5RGtihBdB5udQjjQb/SA9mwqVFSOKS4m9Y4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=VWuqyVPcnx/J3y8CuPC/zm3PuY8ReWL5CXQyYBoXFHlzVBgiivN7lYbthaHdEGj07
	 /hP3HYEC4Itd1VHLTaXUHsAizILxheUkssAtrRF34ezg36i53e+H/mGPjL7gGtayXp
	 U4FgxBkjoZTkk9ThC57Z59WuK69IzTPtk8Abdqmq/GmXK3F6hJ9+jLPpIRaXUnnr66
	 WXbRDUdVFUK3JsB2oWU2lWcesr+VbVzcPbK+CQBAmJuOpJbcmOhew1+91nLCwWsbSG
	 UQ+3zfd/T6HzthSqpmcpl6SMpXlzoFsvvkl3Au5zmydYaAhvYuOneaJTOvuDviX+uB
	 u0SHTFKqPY78Q==
Date: Sun, 20 Dec 2026 15:33:41 +0000
To: Jonathan Cameron <jic23@kernel.org>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>, David Lechner <dlechner@baylibre.com>, =?utf-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Zhiyong Tao <zhiyong.tao@mediatek.com>, linux-iio@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, Ben Grisdale <bengris32@protonmail.ch>
Subject: Re: [PATCH 4/4] iio: adc: mt6577_auxadc: Add efuse calibration support
Message-ID: <eSv9h5c86zKNMnW3kEqw0h7onEFEkKsyeVCglDtxKjEaYDMHxl5xXK-4SOm_tvd6b8v3FUXPJ2TauL-Tkdm70x25ukRJANfnAtKzCWmH1rs=@protonmail.com>
In-Reply-To: <20261220151955.2032643b@jic23-hlaptop>
References: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com> <20261219-6768-adc-v1-4-6f05e5eb6d37@protonmail.com> <20261220151955.2032643b@jic23-hlaptop>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: e28de1915873a82aa9361a22ebfe52e8ed8af075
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

On Sunday, December 20th, 2026 at 5:20 PM, Jonathan Cameron <jic23@kernel.o=
rg> wrote:

> On Sat, 19 Dec 2026 17:05:00 +0200
> Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org> wro=
te:
>=20
> > From: Ben Grisdale <bengris32@protonmail.ch>
> >
> > Commit 6d97024dce23 ("iio: adc: mediatek: mt6577-auxadc, add mt6765
> > support") added mt6765 support with mt_auxadc_get_cali_data() that
> > returned passed parameter as-is, without any processing. However, SoCs
> > compatible with the mt6765 auxadc support calibration for better voltag=
e
> > reporting. Add support for efuse calibration in the auxadc driver.
> >
> > Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> > Tested-by: Roman Vivchar <rva333@protonmail.com> # mt6768
> > [rva333: reword commit, clamp result to 0, use FIELD_* APIs]
> > Signed-off-by: Roman Vivchar <rva333@protonmail.com>
>=20
> One question inline.  I'd rather not generally add prints to the kernel
> log.  I guess there is no other way of telling if we are calibrated
> or not, but it would be good to understand if expectation is that almost
> all production devices will have this calibration.
>=20
> > +static int mt6577_auxadc_update_cali(struct device *dev,
> > +=09=09=09=09     struct mt6577_auxadc_device *adc_dev)
> > +{
> > +=09struct mt6577_adc_cali_info *adc_cali =3D &adc_dev->cali;
> > +=09u32 val;
> > +=09int ret;
> > +
> > +=09if (!device_property_present(dev, "nvmem-cells"))
> > +=09=09return 0;
> > +
> > +=09ret =3D nvmem_cell_read_u32(dev, NULL, &val);
> > +=09if (ret) {
> > +=09=09if (ret =3D=3D -EOPNOTSUPP)
> > +=09=09=09return 0;
> > +
> > +=09=09return dev_err_probe(dev, ret, "failed to read calibration data\=
n");
> > +=09}
> > +
> > +=09adc_cali->cali_en =3D FIELD_GET(MT6765_AUXADC_CALI_EN_MASK, val);
> > +=09if (adc_cali->cali_en) {
> > +=09=09adc_cali->cali_oe =3D (s32)FIELD_GET(MT6765_AUXADC_CALI_OE_MASK,=
 val) -
> > +=09=09=09=09    MT6765_AUXADC_CALI_OFFSET;
> > +=09=09adc_cali->cali_ge =3D (s32)FIELD_GET(MT6765_AUXADC_CALI_GE_MASK,=
 val) -
> > +=09=09=09=09    MT6765_AUXADC_CALI_OFFSET;
> > +=09} else {
> > +=09=09dev_info(dev, "Device not calibrated, using default calibration =
values\n");
>=20
> That's a little noisy but I assume we don't expect to ever see this on pr=
oduction
> devices?

Ideally yes, production devices should have calibration fused, though
in practice it depends on the ODM. One ODM may decide to fuse, other
may not (especially on relatively old devices).

This behavior mirrors auxadc_thermal.c driver, which also prints dev_info
for uncalibrated efuse values. If you prefer dev_dbg instead, let me know.

Best regards,
Roman
