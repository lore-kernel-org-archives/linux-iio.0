Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797146975;
	b=nfP71hhBFM4VEPKg/LaON07fdZz9izuX+j8KlCV2LySxrdy9GKtBp3DNua10uadtxjEF
	 E11YCGiE+PEhiozY27q6bYUiVkZXcLYG/K7O4wHMK8tWVmKAKvqnmkrzI5mEj7ivnjfH7
	 WPeO4UzmrFGE1P7stEK7RxK+Sa04Q01Q21L6pqrVHmNDDufzXVx6qDR4IxWP7C9bnYkWY
	 F+g7jXa0Qe13Aecu2ELdvyzIw4Hv/mmRR/Yg+THF9nzRdHWKJDvuwf1WHp55V2LVdVPqX
	 SAqZ0C3BS5xFlElIFxH/aRD96qZ+P0xjzGeTv6wr7RVzTEsP5HCfh1ZYpR9TkerRP8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797146975;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=pMDzWpwhijNHNzTUzPBKH6l4RFi+X8u79E9jFT0hLYg=;
	b=eQE2NfCrAgb+UbTqFODFrowx8W5qspsDdFGQBU87jHdaFw16UzknZ/lmMhGFsSiRc75L
	 V8XSEupYhQoS+UQD8YJxVrQWyhIUBaFLbp2JIDbSBsDOb6PjEwl/p5gUBAyT8sVwZHPyL
	 lH16PrwSdPY6ERx3ciIxztpcIKVSlKAl1WIRnIVmyeEsf41EEKJa4VWEgEb/LQlGzeImW
	 K/YMhYmmKCATMuPVmQr0wdBaUcsZm75qPP5CWlsIdhvYVSzEav3N5tmrt1/dQntekhLEt
	 T3/UA4JQDe0uAe+I58tP6I5111dzDEz+g1xE2BCdjzNbktcNbwlCp4+AhJKZ92YoSfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yosoro.hk;
	spf=none smtp.mailfrom=yosoro.hk;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="b/m9+tsZ";
	arc=none smtp.remote-ip=203.205.221.245
Received: from out203-205-221-245.mail.qq.com (out203-205-221-245.mail.qq.com [203.205.221.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5669F606A329
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 07:29:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5669F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yosoro.hk
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=yosoro.hk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=b/m9+tsZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797146970; bh=pMDzWpwhijNHNzTUzPBKH6l4RFi+X8u79E9jFT0hLYg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b/m9+tsZrKoRGUVlJQ6A0h8MxYVR32tkRcRhYKWImpyxI0UpQ+g9KbqdzkgUbhyT5
	 PP7i4LiHmYqFbmejK0dOnFmpCs1XLxEYH2Uh/ancHpPryjutXgrIn6gGh3FCKs+1E1
	 mFnEwwytkqC0KfXTmH7l+3D+QV6MqY8fgxBacNVI=
Received: from [192.168.123.32] ([2408:824e:2703:9a11:534e:5a92:e3f7:7e0b])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id 75AAA24E; Sun, 13 Dec 2026 15:29:26 +0800
X-QQ-mid: xmsmtpt1797146966t0f47y67x
Message-ID: <tencent_84A3908D2864007945537425302295000005@qq.com>
X-QQ-XMAILINFO: MQAOa38Yz/8/6VzOka20taOm97X8SzUmpQDN2nNg9wtu7Xg3Jq6ScNGUaKSJdb
	 BrjlSUZYGOqUDf/BYvW+9yjkg457u6pViGTqjP3j3+JJJDv88UXtffbNfwxvknWVC+PjD3r08H1h
	 N8N+iYBBKMngQPaSSadxQTsBVIIYImVdYpBszRpc2wwPELRtjq5o5/9jiwV3sLl6Ea7KlydG2x1O
	 JWYlYZRcx3RJClGvywF6chQAUEkUS7QCoDm47xpFasuGudcKWXuWzpmrzf551H7MT4ge392baSKH
	 pHUdSWU1ZuRH2MSmggbAFlprUHOBVyd/RTJHdPvY9KBhzsEXQMVNmPh1g3+rgn6p5A7GLKomrMDZ
	 qrjfmDtjOJvNCbmLERPcdLADSNTl4eAEb2p6d1bgNoC1GG8hyE81B2CFOL/rsEK9gkThATWd+5hy
	 9cmEBHhQRQgEzAb2AiAS0yr2IzAYabLz8ALfI2UCbZNqUIoCxhHCVX7IOxIZQTJAGueOVjCYMXIW
	 akxUATp3B8DjQ4Sm288TLxfUtEJMmoCV0/baqmxbgaU7HMFgiziacDOEpewW56WVAVyoqsH1OjMh
	 CnxjqjI9JwVEEctooL8izE+A6X86X2zUGyVt4Hu6/5+cPXjEljWyHxDyxgXpgmrA8KWUVUN83Jxa
	 yEp13Wv0cGa2n2ebRt4c7OGvbYRpJ7wZm5dqtijvHUFscDcVjWd9ZDGtaxTAnHHXN2xEard9Pibs
	 aGmzmj6jD1lKpmPXnJqKUOPAs50viVUoa3SiLNRIbqLzNU/5+pcIxKqnN5fXAD1ORiLFLLjjo8NQ
	 A3yFKBrf1tTMa+uptkWB6fLUFHMv7bnMBGu+rsPfO6gkZR/lt3W0+49taaCCatPk3J2V5MxUGu3t
	 MMt9PHHAuC/T9nyERB5LFIUxt9ZHq0vMwdONxejkl5ATcRZbEPvahhXU/Qkn1IanSNb9iQzuzsiV
	 gTEbmBZJl0lg06tpynQyg/fckg0wpNufQPFEJM/3hDPLSBj/raMcIK18M8O1HeVR397n6KL4kzGl
	 EPHsFX8dSr+AhsgSez0E8i9qlHZKYOxRBvUosPt8sWnp0VNFrTHIyU3VbzJ1GEncewKfpgESGwmo
	 mkf2RmnY4/MM3z2xwrsEsPSiwfWVG9tsKJG2oA
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: NanamiKite <nanami@yosoro.hk>
To: Siratul Islam <siratul.islam@linux.dev>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 Nuno =?utf-8?q?S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] iio: imu: Add driver for QST QMI8658C
Date: Sun, 13 Dec 2026 15:28:51 +0800
X-OQ-MSGID: <179714693109.2875179.7185244356747561494@yosoro.hk>
In-Reply-To: <179709192435.8936.17878739446845630260.b4-review@b4>
References: <20261212-qmi8658-v2-v2-0-05e7dc8d1a7d@yosoro.hk>
 <20261212-qmi8658-v2-v2-2-05e7dc8d1a7d@yosoro.hk>
 <179709192435.8936.17878739446845630260.b4-review@b4>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Sirat,

On Sat, 12 Dec 2026 22:12:04 +0600, Siratul Islam wrote:
> > None of the existing drivers under drivers/iio/imu/ or the QST
> > magnetometer drivers (qmc5883l, qmc6308) match this hardware: the
> > QMI8658C uses the QST/FIS2108 register map (WHO_AM_I 0x05 at 0x00,
> > CTRL1..CTRL9 at 0x02..0x0a, contiguous 16-bit output registers at
> > 0x33..0x40, soft reset 0xb0 to 0x60, and coupled 6DOF/accel-only ODR
> > encodings).
> >
> > This initial submission covers I2C direct-mode reads with both sensors
> > enabled while bound; hardware FIFO buffering and runtime PM are left for
> > follow-up patches.
> I thikng the reasoning for a new driver in the cover letter should be
> enough.

Will drop this paragraph from the commit message in v3 and keep it in
the cover letter.

> > +#define QMI8658_RESET_DELAY_MS		20
> Why define this as MS but the following as US?
> > +#define QMI8658_READY_POLL_US		(10 * USEC_PER_MSEC)
> > +#define QMI8658_READY_TIMEOUT_US	(500 * USEC_PER_MSEC)

Will switch to QMI8658_RESET_DELAY_US (20 * USEC_PER_MSEC) and drop the
multiplication at both fsleep() callsites in v3.

> > +static const struct regmap_range qmi8658_volatile_ranges[] =3D {
> > +	regmap_reg_range(QMI8658_REG_WHO_AM_I, QMI8658_REG_REVISION_ID),
> You sure these are volatile?
> > +	regmap_reg_range(QMI8658_REG_CTRL9, QMI8658_REG_CTRL9),
> > +	regmap_reg_range(QMI8658_REG_STATUSINT, QMI8658_REG_GZ_H),
> > +	regmap_reg_range(QMI8658_REG_RESET, QMI8658_REG_RESET),
> This too?
> > +};

Good catch on WHO_AM_I and REVISION_ID: they are fixed read-only IDs,
so I'll drop that range from qmi8658_volatile_ranges[] in v3.

For QMI8658_REG_RESET (0x60), I think it needs to stay volatile: it is
in wr_table and triggers a self-clearing soft reset on writing 0xb0
(Table 27), outside regcache_drop_region(CTRL1, CTRL8). Keeping it
volatile prevents REGCACHE_MAPLE from caching 0x60 =3D 0xb0 and replaying
a reset if regcache_sync() is used later (e.g. for PM).

> > +static int qmi8658_set_samp_freq(struct qmi8658_data *data, int val, int=
 val2)
> > +{
> > +	unsigned int odr_field;
> > +	u8 ctrl[2];
> > +	int idx, ret;
> Reverse xmas tree. Or if you like the "int ret" to be the last, declare
> it separately.

Datasheet Section 16.1 notes that configuration registers (Table 22) do
not support burst writes, so I'm switching this back to two single-byte
regmap_write() calls in v3. That drops ctrl[] and restores reverse Xmas
tree order as well.

> > +static void qmi8658_power_down(void *ctx)
> > +{
> > +	struct qmi8658_data *data =3D ctx;
> > +	struct regmap *map =3D data->regmap;
> > +
> > +	regmap_write(map, QMI8658_REG_CTRL7, 0);
> Could this "0" be more readable as a define or with a comment?

Will add a comment here in v3.

> > +static struct i2c_driver qmi8658_driver =3D {
> > +	.driver =3D {
> > +		.name =3D "qmi8658",
> The part you are adding support for is "QMI8658C". So it should say that
> here as well as in the filename.

Using "qmi8658" for the filename, Kconfig symbol, and driver name while
keeping "qmi8658c" for compatible, i2c_device_id, and indio_dev->name
was intentional: comparing the QMI8658A (13-52-25 Rev A) and QMI8658C
(13-52-27 Rev A) datasheets, both chips share WHO_AM_I =3D 0x05, the same
register layout, and the same 28.025..7174.4 Hz 6DOF ODR table,
differing for 6-axis operation only in gFS =3D 0b111 (+/-2048 dps on
QMI8658A vs NA on QMI8658C). Keeping the base "qmi8658" name for the
driver and module seemed cleaner given that overlap, though I'm happy
to switch to "qmi8658c" if that's preferred.

Thanks,
NanamiKite

