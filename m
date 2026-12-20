Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797742240;
	b=GRIjYMUtyZGkf3hzlgYxWOR2I9M7MPyP+SQ4bF6mJMuIOpGpdz/NGD/n323Yr54PSYyS
	 LZnhoRXe1FcV5tPaBhGsPbv5wHfNQJfUiUWebs3jgmm4zFI+7WRG7akq5saeBb9lo8Gto
	 3RXv3jZMwx0sW/R3FYkxiZ3OopUEBVCdocnMAfmDNp4KJiJ7oQ9YG+NKtNpWrL61WxQyu
	 as265mwq6ytj3p1eyM8FeG83a+0lUQiwOg7zn6sjojnkv2J6BocgyeTCsN4njxWw5ZWXm
	 RnFttKLNwonyzaKsRXcy7OHe42rATj80Lf+qF6zNUYdYQp2xzTgKYp+rDxzZRKIkhKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797742240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sPJgnHNdVG9Up6/efCheUnIbGX+e7ACNVljMVEIsNLo=;
	b=e16kqdNLqpit+gEDgyt4YmUQ/kXxJGrd29iid5j02dntrhk+G0iwg9Bgn1D4f+2TPPOw
	 XbQkfFoKxvXLB0nMOZuoUyOHAbO6hwfpLPgTKRJynKrZ4TFVsRBqUzj5fZ4cMth/gpwcN
	 j4wvqbj1hiVBx+7mCGgFfHhxjtHtyyspXw6NsxO+y/G4QwxAIA2dot38e6tJTqkaqcQQT
	 BjNm44DmyrGbnlM652HPrqRnQax8y0rh0bL+mhuxM5ShocAYqnfEJsZnPuqfEfScQSwty
	 q4C40L5tIoy6A/Y65fMW+fYYywFYV/bNYJsT1dl4RiS7CWneU0P0xZnk79zLGFe/waA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z6sQ4hUS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 908FB606A32F
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 04:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 908FB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z6sQ4hUS
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-681edb86d64so86019d50.3
        for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 20:50:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797742239; cv=none;
        d=google.com; s=arc-20260327;
        b=IzZySX3o4kQbCZd1tyPNIxg7KV80icuX4uyvtdzG8X9i2bh33aBay2i517pop5m6tQ
         7Oya+2dui/sWmV6Uq2BWQRvm5ZM+Zn8+H+s3tjZK0eQs7wYMtnwC39R+UTOMssziESCl
         PY3B2Mte+VKo/hIUGsmOHet+P2VBEseJUQCiNAmDVdcKo33X+N/dGv5radIu9a1SDG2n
         wj7iokM6heOjXCmalncQ9FwNrtQHB1u61YqR1VODlY8f9BVcc0k25eC9Q1q6XmAFqi9x
         VA7j2nfYQYpXm8v4FaYZAnu6UtVWzCaHQV1Bo/tKlCxJ8rDOZmMDPEybug240XmupULH
         0dQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sPJgnHNdVG9Up6/efCheUnIbGX+e7ACNVljMVEIsNLo=;
        fh=IdzgQixR3Gv75saJlw/1kfEIrMPwX5LEy9LrAuCNV88=;
        b=bdzDQic0NY0juP3UPlbTcLleu/8DgWFYoolN9Bgpb5gRvvbSoq7BCeYW9o3iS6c0Tg
         Ezgv33RH/PN76rm8eqMYkWHpuln6nJHNZJtt5YInKCYqcsBA93GgGAKYSVhJpGxmcDei
         Hk03meq8AR3ghFOL0PZXR6NXfRPlBPUkJ+dAq/Hv2LRqHg5cKXmgJahrUHZ2PpW4dYfF
         tcVO5TQc3NytpCdgyziDZPLYpZK3sBSbrwwTQZiOIm0iwZ2mpdVVUScx6dxIMXRjBxI5
         M9qshMx/3lkKWEgbrDLoT0/S/RHD4eeuTU5TIs7Ru8dU07vD5aSW5WdaiU5vkM8ICK9P
         elZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797742239; x=1798347039; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sPJgnHNdVG9Up6/efCheUnIbGX+e7ACNVljMVEIsNLo=;
        b=Z6sQ4hUSKzsX0abbJoG6Q8jH7585RyJf8UDEJHo3rDdhnCfMxWCcDwhl6Meoae5bE6
         S8sek3WGCsQJaNmcbxCv8MGhHjlbJ9auvDlsAz3cXIqhBciTp4Ux0FAjOaNRGFJWLtRx
         LgZ2BuLnHsFZ0U2W1yGUp0k/SUHgUbDVkZVsZYauk1LbsZYtpTszHT/VV45Nmuxpyhlr
         /sSEg4E6cJR2hqIhUnK/1fwDE1S+Myn2SwYcg+UCA7AdQPDCj+t4MU1C+9MkqAZa3Qhz
         RQT6mKpYFq1IBcUVv+W/qD6bFIWpCJF8vRK/cQkmCYu9tC44uZw92400/uAljnomTttm
         tnPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797742239; x=1798347039;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sPJgnHNdVG9Up6/efCheUnIbGX+e7ACNVljMVEIsNLo=;
        b=qeP4vl0q6U8PnHRpSdw4c4wVsGWxExLkfdur3VLO/WfVipiN6YTyK3aq62RXdRRkkb
         znKgeSaymzyFfluK7N+I/yCCtO9wLVxWzUh8k+Tbn6TLJ9jvjoo3KXICNlUm8F6wW7x1
         ba25MId8+p3HbJvEBSYnLa57RxDQ6kPPqDujxVBKIO3R4HRThq/Z150DyAeVX10eQ613
         cLf3XbQm07BJqYXksplhyfiZxoOmcUGDrwFSQj7IgTaPg7oXhWOeD5B0TeJekMhSUoth
         bDDVS+6/wFLZeuU2/+vqb7yUb1r+j8CI/jrpU1QCsc5AAwNPeIn5bXKokpOvT85xrU4E
         bo6w==
X-Forwarded-Encrypted: i=1; AL+hErF9vYC73Am2rK86eL31F6e64GNVtLYRowUuBjCSRKgLtbyKsRORDPe5xnPKYCgeefYW+Y73fIQB79E=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5RIxOvQWGwd5BnDJjCq8fr3Osqowe+4Yz/Enqgp/mNiWk3O4b
	SY3nxFyc5nqgHzdoFdsHldiROg8NUD115ZfHRzDUEzsIj3lnuzM/UaX8mJk1F0maRfI9rsIsHXu
	nCwbnez9XEZyBb2S2UexWa0zyNNx7shs=
X-Gm-Gg: AZFdTZctGfuVIttKjtWtwIthIXTNT8w5KWZCzItvrDD7BuD99R/rpAw5CQ44z2i4Sn5
	aJO70UxaBHl7mtznhKDpVOipRI4gWnBHgElw0hGEtc8VpfYoe0UcLfFs5CEVXUNo/6WPBjKOPOQ
	YI5TiRxutmxkdEEX09w/pkRJ0o1+yeBLj5PoojpDl0yDYtw18calF8+E76jUch5xQUu+Ef77eiV
	n8f4vzhl8rH/2/nYxvZl5I2qy1X7SEMtgwRuZHurD2F7i2vdsfzFWkJfi2Yp1K0hLmFK9euFAEq
	4mOFR0ReGRtdpvfB3r0U89ts7KGKxkyG6sYBu++h58ckOpHDJQPqpt4bLOra8S9gmmJDhoIHtRN
	+BsO4YdolHHcEDYtTsPrWd9qHzJunnvmnltAIdqRQwNspD5Jip5o5l2e5sjuQU++fxF5ukc59Tq
	f5koUHhfrizpmeB7iVu8cM9OWfS6IffXZSQR32Yl/tJUXMK/cLCk0=
X-Received: by 2002:a05:690e:814:20b0:679:ab08:5285 with SMTP id
 956f58d0204a3-681da904a03mr734010d50.82.1797742239540; Sat, 19 Dec 2026
 20:50:39 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205-tle493d-v3-0-19fc44f81339@gmail.com> <20261205-tle493d-v3-2-19fc44f81339@gmail.com>
 <20261206235153.6fa0be86@jic23-hlaptop>
In-Reply-To: <20261206235153.6fa0be86@jic23-hlaptop>
From: Viral Patel <viral8854@gmail.com>
Date: Sun, 20 Dec 2026 10:20:28 +0530
X-Gm-Features: Aa3M54pUbzZWZftG68OwBfQUPwBMD3g-6ouowq4Kvrk_xKZuZr5vLaDUfoDNhDw
Message-ID: <CAFkCdFz6-X9zJdpj0KtjbDL0HBDkx2A13iOy7-m3ZfB4eynYFw@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] iio: magnetometer: add Infineon TLE493D-W2B6 driver
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Dixit Parmar <dixitparmar19@gmail.com>, 
	Victor Chernyakin <chernyakin.victor.j@outlook.com>, linux-iio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, 6 Dec 2026 23:51:53 +0000, Jonathan Cameron wrote:
> Please take a look and reply here with a brief answer to each one so that
> we have it for the record.

Thanks Jonathan. Brief answers to the four Sashiko points:

1. [High] The broadcast reset in probe resets sibling sensors.
   Valid. The user manual (section on reset) recommends the reset
   sequence after each power-up before configuring the sensor, as spikes
   during power-up can leave it in a wrong state, so probe sends it.
   But the 0xff/0x00 frames are not addressed, so with more than one
   TLE493D on a bus (up to four with the A0-A3 variants) probing one
   puts the others back to their reset configuration. A single sensor
   per bus is not affected, and that is the only setup I can test. I
   plan to handle it in a follow-up together with power-loss recovery:
   when a measurement times out, re-init the sensor instead of failing
   until a rebind, which also covers a sibling that was reset.

2. [Medium] No I2C bus lock across the reset frames.
   Valid. Fixed in v4: the four frames are sent with __i2c_smbus_xfer()
   while holding the I2C_LOCK_SEGMENT lock.

3. [Medium] A torn read is possible with clock stretching disabled.
   Valid in principle. The driver waits out the typical conversion time
   and then polls Diag, but a conversion that finishes during the 7-byte
   read can mix old and new bytes, and the single parity bit only
   catches some of them. The fix is to read the data once more after
   Diag shows the new frame. I would like to do that as a follow-up once
   I can test on hardware again, unless you would prefer it in this
   series.

4. [Medium] No power-up delay after enabling vdd.
   Valid. On my board vdd is always on, so I did not hit it. I will add
   a delay based on the datasheet's power-up time in the same follow-up.

v4 has Andy's changes and the fix for point 2.

Thanks,
Viral

On Mon, Dec 7, 2026 at 5:21=E2=80=AFAM Jonathan Cameron <jic23@kernel.org> =
wrote:
>
> On Sat, 05 Dec 2026 12:51:25 +0530
> Viral Patel <viral8854@gmail.com> wrote:
>
> > Add a driver for a 3-axis Hall effect magnetometer with 12-bit
> > resolution and a built-in temperature sensor. Communication is via I2C.
> >
> > The driver runs the sensor in master-controlled mode. As /INT is
> > combined with the SCL pin, the interrupt and clock stretching are
> > turned off.
> >
> > Communication uses raw I2C transfers rather than regmap. Once the PR
> > bit has been set, a plain read always begins at register 0x00, and the
> > register address byte of a write also carries trigger bits.
> >
> > Channel data can be read through sysfs and through a triggered buffer.
> >
> > Datasheet: https://www.infineon.com/assets/row/public/documents/30/49/i=
nfineon-tle493d-w2b6-datasheet-en.pdf
> > Datasheet: https://www.infineon.com/gated/infineon-tle493d-w2b6-userman=
ual-en_dc6d4e62-cde1-4d4b-87bb-c3368e25e35c
> > Signed-off-by: Viral Patel <viral8854@gmail.com>
>
> https://sashiko.dev/#/patchset/20261205-tle493d-v3-0-19fc44f81339%40gmail=
.com
>
> Some interesting comments.  Not sure there is much we can do about all of=
 them
> though given the unusual nature of this device!
>
> Please take a look and reply here with a brief answer to each one so that
> we have it for the record.
>
> Looked good to me btw, so with those minor tweaks Andy asked for v4 shoul=
d
> be ready to merge.
>
> Thanks,
>
> Jonathan



--=20
Best Regards,
Viral Patel
Cell :+917359748089
Email : viral8854@gmail.com
