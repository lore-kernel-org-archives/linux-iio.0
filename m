Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797266814;
	b=ge0Jcgj5FLUpwptRXiPg+Z6r+7gXKkVY3yFz+bh98fFCDUemUD3JzYa36Uvz1oofSVjH
	 ozQL3CjQ3qzo3bHIgU47Gg31mCNJPD5s6NH+lJrUEHhoQwWPhtoJUmkZnfAkqUUurtMKS
	 qYjVvHdlyfsvO+TiCy0PfvaQWIcm5h190nOEqluFlfq6ow+tOn5fm3Jq7fNDSE170QF21
	 xSJqjDfyoaM+6JcCx+d3HC/wJtFu9GeIT4kQmBsFHwvxEXZMSLnDraOjoTvTif1MbLHfk
	 +mKGqXi3o7d7i8h6ejx3NA3ElBcuoRZmQndM1mU/RGILhUKHHJcR2CKOQNEXfdzwWmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PzbWajRDk3cD6F4ff9Pqjd2kp5xrxDqCgMYrwBQxpeE=;
	b=zEsNVN8QnQXwDJHeHocDsC90M7MOM1vACoAebTb/I5n5tVnNF5SpH5bOYYqd19qbPvkd
	 RyIZKkaGLOjeFinIpTasxtACCC4bfDQr2ozwa1MmCsAHPsJ/o6AFoZE+jmz7sgiU/GhT9
	 Ku7G+NvsgpSiw+kvmvDJYkYo4pelN0DkagpKroS48ITbmxIyThQptiTAG3wlSGhr4npQ4
	 jDA4R4HnV9Z68B8Z2IIf9jvZkl9tUa6p1TqBgjWfs22LZtF1pI0zGB55nOyrCMQRy7UeJ
	 X6XeHfZ6FwP0/VlAeqPDJU19+EUfAYB7hgHUIIQFu1mSNdSlYMPoyiZPyThkkUg+9Aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDpvsCkv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0645606A693
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 16:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0645606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDpvsCkv
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-6806c12999fso1566561d50.1
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 08:46:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797266813; cv=none;
        d=google.com; s=arc-20260327;
        b=IdS544JVWp8QB8b342InmPdIQp4UyjOeYs/7NZ1/naqwXvvEMs6VKyYMQVmAHoLjUa
         wmnDuMQDtln6ulMkPeG5ceaHz5A5DTSX/aL5TxyvlYL+B/Rzq6RwhQXuPEu79VC2+r4l
         cqpou5jPc1VM/pgsAk9NHMnMBUqXH1tIcKKjXhciCHVAtJBrhQZU76yoiuVqtlpbTx9/
         JP4ZriNErKAFFLXVxVwVKjNgnJJ7tdW5ZPYtk6KiRs65xGcDkecp3d0AYwtWpAaIo313
         V8Y4ntulfabRZnTUrWmEvD+zUceMevmsBrAoZRw2GrZlbUTnLeRkevx4rM5jn03bWCPS
         rI+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PzbWajRDk3cD6F4ff9Pqjd2kp5xrxDqCgMYrwBQxpeE=;
        fh=o24xxwsk/ufSbCEe+aQtLzZRP5hZdXmZB/tAjR5njTg=;
        b=tCC6wP2zKpnZHcXQtwxmUAyVVk8dQyPMIPuBZ2Qhj9ulcWsQGljbrbvAW9J0i27Wy6
         2kSzg0Sb2iert0rDFsd/qQtmgVlFmGm32+v4mxEnDQvGNx9nBlc8VBkuSjGw/oYJkkOY
         Nh6lD3XSBSdO4xm6wbyV1R/oU5YfWRMh3eKt+eguQGMNuHESFT/a2HhZML8wKmjvnMLH
         bv4V1rDijUm+iiJ2GCwRlY8QT2+y+MsMBY8PdZQCPfCTS1SNtC2s0j+CtMJs641xvurL
         patVBA504L5zk8yN+eWhCtLeekKDWBMCWW72JE5ktvoz2x8Ou+oQ+pwfU+f+5j93vLmY
         f4ig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797266813; x=1797871613; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PzbWajRDk3cD6F4ff9Pqjd2kp5xrxDqCgMYrwBQxpeE=;
        b=YDpvsCkvlZyHT7ytbfdN6reEfF22r0RPmREFzELTomciU9Cw9cKXWSOG/ndJpp7fze
         4t0OETyrvXhvURU4NKrfERW7W6/3hLnJjNZtM5FGBe64tgT1mKAAi3pJGDym9sHxKkym
         LFkbAv/SiHUoI+43CIw8V7uVtaG8r4SljjE5A299pMg3jz1HiiCTSamDRjg2MXyHUsVV
         RTfR6TLm8xK22kH8K69/CnX0ejdSJOU+hItR58gPq2z6X3KT0Lg8e520ffu1QeUNipEN
         61Pynglf6w146vyobHBkAz6GIRkcsBNZKF6yloYHq230pcpYqQeOFSl50qFqgS3aXPL4
         fBQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797266813; x=1797871613;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PzbWajRDk3cD6F4ff9Pqjd2kp5xrxDqCgMYrwBQxpeE=;
        b=UyKNGHX57u+DiQXNd2uMsAJX41tSrY6U8AD9IZDD+XzLl9Tn4ov7IdaFLCVDZtTaPh
         4xRw+5P2qbJtlM08c7YmLyfaxa2XTdF3+jWxhJSHpmiVuDpKx0Hl1scNlIklTm5e6/zp
         n7ZZA2uIA81GncUNnqVMgq/u4vKent9bvTU7LJ/RKh9tdO8K8bmJILNyXk/tisvSLJv4
         tpbjaZ8vZqIbz59vqWBcVm8c6Nmv4b4GTQrWjlO6H5WnMnGwcX3+PK7KNt/7aDxL6lTy
         XmCmVzXB6tHM+qtIYx6xgyd7X1mwraSvyklIEd6rX7lChTEMprvTXyF/tXVzC3oNUp5M
         HwYg==
X-Forwarded-Encrypted: i=1; AL+hErH9FduHngsmt6A0q3nfWSLN7vgoAH1GI7pZIXOC01WfyvuvXHGpyJAAt5bLCZkbWs5UJoUVkmUHYBg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1+smbfXUeUOVFynLnepVK4xsQ9oVK3XA+0VSzNKV7mCLuSiM1
	D4Enejl22IMIT2dztXgFm4MiQrEWLh7gDp4e3Nds8iPTyH6RwFX2ON864wY2izlANJ35/PGVdpd
	gYChoxelojO5WZGfj/vVpKdLYUIHCON8=
X-Gm-Gg: AZFdTZcNj3lMXxZmtxB86zPQsK4l+1T89JhagdkmzqUllJFgs/BimYmtccrgMYsyhpn
	wXFYKYhfDAAlI2NOrr5C0SraWweGmwMxB2yGsDof1bP9oS/ve+oFFvRnGm9B7IlWSWxfbJ0j0RE
	NA0R2v7Xh+DlEHORCmrrTtzU+bO6oxJSbsWtvRqWVC5p+gQMPoOTEXQwexIvBkqeWUiMBAo0NZe
	0+9/XkVv8MfrUgBcGoEtW5qpp5zfwpHnVoVJzF5JQ29xOAKHHj4lUAxJvldBZeEuB2u9fq0WuHA
	hY9/3kk5xBVbKTvTZO5yuBq47bPhHobIhbXpf9dZvWkpVikv6LQYx3tlFTQbIimGIJJEJoCnuis
	oM3q1h0o6VKXd9m8tdH+FN+n0XjEpGwg40e9z2KraNEYXgNmZfPUW7lyAx6HyloXYy7CfGcSreO
	Z0CqsF81D5Ju9E3W3LnyQOmeywo/c0IsTpGdK846RZ2EaByIB2/iYoiQZKagPR0q5Mupgd0z79Q
	bVLd0qpDZZGiKW5ZWAOu8Jx7wmHCpNuC8uziynGHraqfuQ2+CxLNAk89TwuWA==
X-Received: by 2002:a05:690e:12cf:b0:680:490a:47b with SMTP id
 956f58d0204a3-68064381918mr3734813d50.15.1797266812718; Mon, 14 Dec 2026
 08:46:52 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-b4-bma530-v1-0-4fc743693cef@gmail.com>
 <ax_NXTnmzUnV3o9g@ashevche-desk.local> <6fdcda10-eb60-40be-9859-ced11c465597@gmail.com>
In-Reply-To: <6fdcda10-eb60-40be-9859-ced11c465597@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 14 Dec 2026 18:46:16 +0200
X-Gm-Features: Aa3M54oA_xXyPSYvjRE99LGzyokmklPYAGEB2jkowyYsuWNcFvgDhnoRRijEZWk
Message-ID: <CAHp75VdaCCy2AVqs7PZAbYSSEBOR-83_ikCJqM-HHCrDjSPzmg@mail.gmail.com>
Subject: Re: [PATCH 0/2] iio: accel: Add Bosch BMA530 and BMA580 support
To: Haipeng Lin <jimmie.lin@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>, Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 6:32=E2=80=AFPM Haipeng Lin <jimmie.lin@gmail.com> =
wrote:
> On 12/14/26 6:05 AM, Andy Shevchenko wrote:
> > On Sun, Dec 13, 2026 at 10:13:27PM -0500, Haipeng Lin via B4 Relay wrot=
e:
> >> Add a devicetree binding and an I2C IIO driver for Bosch BMA530/BMA580
> >> accelerometer. The driver currently supports acceleration, temperature=
,
> >> a mount matrix, and selectable range and output data rate via direct
> >> reads.
> >
> > Why a brand new driver?
>
> I considered implementing BMA5 in one of the other existing drivers but
> none of them seemed a good fit. BMA400 samples are 12-bit and the data
> and configuration registers differ (BMA5 samples are 16-bit).
> BMA5 also suspends through a separate command register.
>
> BMA088's accelerometer is closest but the data, configuration, and
> power registers are also at different addresses (0x12, 0x40, 0x7c/0x7d).
>
> Folding BMA5 into one of the existing drivers would need separate read,
> configuration, and power paths, which wouldn't share much with the
> existing code. If you had a different driver in mind that we could fold
> BMA5 support into, I am happy to explore the option.

Keep this summary in the cover letter in the new versions of the series.

--=20
With Best Regards,
Andy Shevchenko
