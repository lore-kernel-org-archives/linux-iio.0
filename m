Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797343002;
	b=v/mcakdst/W3J7bqh8oz8eybMkN0bPnPaDBX13B+/9s6veWSJrgbCflmqtHRf5pmYX18
	 gQOKsp3vejcK6ZhuasSCeh/qedOQvGWsYP1Wy82JYLYeZ3SL4fALbAFerj8tf4KFNGeT4
	 1dZY7/IM8BCT5k6yOdL/Fkx4GOoBIOltmO7Z7oibZ2iSpVV3cAj+Os4Qzh6LRDSFO0fHd
	 DgyTTKSiNmv4tof9sYWP7Ndo/IXExp43wyjhgKLpESxL8DZSEVMAC9EZGI1faNXLmHKQB
	 LKRyAptRDZkXZvL223QJvPDLIXoaZSfytcn6CvA1/kc5q7L0BbKT//ttzQRTy8Stpzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uSKJENHnMAC2wpDpssC+QEwVWJWAIy0tpygCT+IccYs=;
	b=lssAetKCtrKChpkUPXj7qrt9pyaM+ngUGI2Uh2dEja1NFl6V3YSay1CujXUfTZNJReq4
	 mirxFag2RI28rA/ctY13Cf7X+fgwA3pcVDuGqH3Tx24LeRbnxZmQXmNegXQJ40XId6C0Y
	 Wgr89SbRnv2ulRZf5+ntkdmPYDuZLd8jPThsfPtFJ3kkMKN/3QfoVuxnhN+350ooxfB1I
	 xUjR7laaFnEyeLqcLJBOCGUte22rt5rkmeJqf4lOcMTaznqdrn6m/k2Mw2s99dBQEUepA
	 h7Cs7jkH8Af086g+foqS4zC61KTx44l7Ut1YcSJf452+avsI8VIX1RF9nHhozCdmPsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GX0FJS1B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C467606A31F
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 13:56:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C467606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GX0FJS1B
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso8236487b3.2
        for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 05:56:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797343001; cv=none;
        d=google.com; s=arc-20260327;
        b=nb36nMBWjQHDtcMINg8tthYc4eT75HbI3gMZ6AeZNfM5X2CTLp4blM2PxC3PpHt+P6
         sNOvh6Jcnh5DeuTLI2b91m5ZI3KudBRHR/qqFHEw9wYMNetCSzYVuYUdnN7f0ahE0CMb
         AMuJiXWpMJjCTGYDwrNftkYWzpo40VINbELOqUAatgOtDr1x2is5AvNAIqreAmd1uOkM
         eimJ+cYkh2BzeM5LloLk0f77FKEuRGWWv4cFBNGlG+0PLRX/2Ro3cmXKvUR5sjz4NKYZ
         h/6vRlnoA0z6PJZbjS807Vqe9ZCIY7Q0rZuVcp2cqiQASbYjYSe/5NurmCKueXMu49Fj
         20fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uSKJENHnMAC2wpDpssC+QEwVWJWAIy0tpygCT+IccYs=;
        fh=rC+2nINIKfFWenbp0p/uhV4MjKXYVUYu6API+y+14gs=;
        b=hCsyMwk5Lt4pM4w9KfJoScbuOzwCzG0fJOqYGq0GfBhu26mXdjIPxe5dAaq1bVovvY
         +R7B0KDZtFpGmqFC0GB/GooZikA7W4612/nM4S203HVuipLE84b+CqfmAPDZPxhFYGLz
         ektDqiRk+3BIfT9gkyIJu/evAKEQclJeeZESua7R3tXShU+nF1/w5L9/PbdV7bb7jMcg
         JmjmYd5e0e/FV8KFj72xqhEgd3SbxnZnGJyiuoVq0on05bbScnLBAHQW/gCa1ItZX/Fb
         1d1JOWq0wVd160epOxvSDgN4nIuEdEmNPqgYnSujzNbsdYUbwWWZ7A7GHaEbjoOVQCcz
         46+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343001; x=1797947801; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uSKJENHnMAC2wpDpssC+QEwVWJWAIy0tpygCT+IccYs=;
        b=GX0FJS1Bztq2untUVEjZqKk2haCqQcUUq/2/HNzIzHe8KXxgGJXfn2TBRPhSLVGotP
         sMYLctb8QLRnkQKAf0vFaRJ/TFG476khw+l1EdsSBYvDumzdcEkoTMXHPfiWY+t4TBBK
         Yn+YzPLwAFqgPBhC24iManMamdep+H2mFy7gCJBpzxtrLsi17YyzAAOs8fHBTAgRJaDB
         mA/i9SM8HCPG/7v64Ju7XySE1IkSnrTSkgcK6ossctN7F3VpYIlOziMWadihl+4NHLwd
         b/HHAIoxG7/aMWRLGDDo0WFJoyHq0iS98xRzkWMDPTFLLS5XpKLdiZ4gXjtzAov8kvEz
         RyJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343001; x=1797947801;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uSKJENHnMAC2wpDpssC+QEwVWJWAIy0tpygCT+IccYs=;
        b=jLByLsf3FUrCAYP82u/oV+QkCO6kvvwG9K571aQq36edV2Djey7keFP0PHlbIUG/XM
         27XpkQIBZJwsRRB8dOYRaTJpZGpM8SVjAsdeRxVMsOc/sXEU4Iep5FlkmV69IzxjAsrb
         9g8Mv2h2P8e5crH3R5iruaogCd4iPiqLjsvIwOnF+FTP93j5tJ+YywHVvDLLp2qZgYVy
         u+Xpep6995PnYVleGKuLoZVUS2WI2KiI5ey4dimJrqfmwu/F6h6UJrdlOShpx+84c5jH
         0943vp+EdmwkAl9HY1HqqGt91cMKZIxtKS3oPJKizcNfL6RW9X/yEkVXuxvdYW3BotwE
         +2Xg==
X-Forwarded-Encrypted: i=1; AL+hErFyhNlc7xQ89g7/M9AQ7c+DhOMouMRX+p2/IH8iFzXGVeOq2g8vo6SS3PEQ8Gd2UH7Jgnxa/EZEVBI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpf/UbD35fKzNP5hewTpSqHYnfjuDk/FvfmISJICkn1mH+/JvE
	tS8xfl+GRdXyWE4G/r1chapEXoY9VUL3U31JL6YzoMvCNLBRw8bi4G3zOyuGaarjV6bl6qmoePT
	/ybPnDFICXYseOiAm0dDTayNlXjGn2y8=
X-Gm-Gg: AZFdTZdAB1FzuPvFeNQa9KwGDPS310IU0uwDZX8IRUHgPAwM+O8CSOO2xRoByLvcXSj
	5NMt/+fWtlGn//AntNoyOPvo1fuQ7ZjyEiuOfOTyCXyKpd8MbCLqwoqK93z8PzAUIp2u64hTi7m
	DDNzrfCWyX4SPYA0MvUiT077HJQQJfdkYMhBgwz//rPPbDz7ft1DIHoLS0gWoJFzD/FM7WRz79M
	fwxo6IFWjdgHSbHAa+D9q531c7qkgpb+V7hIVmeI5cY+FasEWkgo2QGX8bsB6vy0BgM9aRmyqW7
	ZYaWBvHq/8u7wvqyuxGGlfCAzIrCFL0tFXmO9EPYe+YPoeVtLzsCH1TSnNl3o+YUa74hUtMv91m
	UgdX4owDQ4vz/HRiSCyTRvPYUUSMixvdyO6/7C33PSQ+XlaWU97FQviC0YQ==
X-Received: by 2002:a05:690c:447:b0:8b4:e51a:c4f7 with SMTP id
 00721157ae682-8b7a5552495mr9251847b3.60.1797343001062; Tue, 15 Dec 2026
 05:56:41 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212120144.6836-1-work.ashmitkumar@gmail.com>
 <20261215130347.3369-1-work.ashmitkumar@gmail.com> <ayFCjVtUqUwAv2_a@ashevche-desk.local>
In-Reply-To: <ayFCjVtUqUwAv2_a@ashevche-desk.local>
From: Ashmit Kumar <work.ashmitkumar@gmail.com>
Date: Tue, 15 Dec 2026 19:26:29 +0530
X-Gm-Features: Aa3M54qLSCbEY8Dd1nKgWgHgvEWw7S97RMVb4CwapoK2rxlcmHxA6b47vnyAx8s
Message-ID: <CAPDQrT_EOyO1YrhV__qQs8Ht0dQBJO+UASe=GRFQeuxNrWX7cA@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] staging: iio: addac: adt7316-spi: Fix DMA-unsafe
 SPI transfers
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Michael Hennerich <Michael.Hennerich@analog.com>, Andy Shevchenko <andy@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Dan Carpenter <error27@gmail.com>, 
	Mark Brown <broonie@kernel.org>, linux@analog.com, linux-iio@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andy,

I checked adt7316-i2c.c, adt7316-spi.c, and all chip->bus callers in
adt7316.c:

- adt7316.c only uses single-byte bus.read and bus.write (multi_read
  and multi_write are never called).
- I2C uses standard 8-bit reg / 8-bit val SMBus transfers, so
  regmap_init_i2c() fits cleanly.
- SPI doesn't fit standard regmap_init_spi() directly because writes
  prefix 0x90 ([0x90, reg, val]) and reads do a separate [0x90, reg]
  write before [0x91] + read (plus the 3x probe writes to switch from
  I2C to SPI mode). So SPI would need a custom regmap_bus with
  reg_read/reg_write callbacks and a DMA-safe buffer, though regmap's
  own lock would still replace the mutex and struct adt7316_bus.

Would you prefer I fix the stack-DMA bug first in v4 and then send
regmap conversion as a follow-up, or replace this series with a regmap
conversion?

regards,
Ashmit

On Tue, Dec 15, 2026 at 7:07=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> On Tue, Dec 15, 2026 at 01:03:44PM +0000, Ashmit Kumar wrote:
> > This 2-patch v3 series fixes DMA-unsafe stack-allocated SPI buffers in
> > adt7316-spi.c and removes the remaining spi_write_then_read() call in
> > favor of a per-device DMA-safe buffer.
>
> Can the driver be converted to use regmap APIs (SPI and I2C)?
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
