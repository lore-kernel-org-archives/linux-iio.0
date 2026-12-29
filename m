Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798525513;
	b=rn4lu5W9+kAlclP3e1+FCEbhqd8s7EP8UFTr0iukjPyWqI1NV4gdQBZV5l4HLju6Tpqh
	 cYXsFpy9TNPZJRXEedUElYsb9mbPlmEVaulrJNrRrntV2bf0yb4v+hK4Mdqz1RECfhZIT
	 M/e6oRbmc56KJUdr4FZd0O89OxX7pdw4teywX78H0F7zDvX7knZe4KI+GmKa1Qn2iYEDZ
	 Tk2zZRxaWasCR/RnYGyg5wRX1+oKawAwkLoyl18t9Q8pCCM1YbiGilU6OAjfjWJgKwQki
	 0oRo1lIoPw7KwQPo++v9H3yUZtuozUjUWrL6h6l1RZIOM8MFQ9Vx1cZpAayOC8lRjQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798525513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6otE0tkCJEUf4jkPF4JRZFpCbygXA8MLdlIbmD4O9II=;
	b=I2WoVVohFVSAftII8J0fXxT0vvLVMLrrGWJRRaOa9smKPuqFEglzTCWGigEn4ldOUzeX
	 abTLW8xwKmsSkqdqubPV5e3EIRxZ6l+Ybc4djjhmduMCZvjtZf3x4NzfcYW0688gMaZDt
	 +6/t+XSZFsylCQrhYZF6Swmjg5v3yiHx825MnETR38fJTIOQJOywWiyKmVHZRLzws2q1/
	 LEOe5xLWlVpTlSM0A6plRixmluIXUcdg/y5+0/mxMmTSw667h/yeiq2WLuBlddGLgr6H2
	 /j1M07RFQdEz22uipocOsea456p2yywOCIFKciXp9Fya8k4/3tWL9IHXD7ECauHblOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LshDIkxc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDC2606A330
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 06:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBDC2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LshDIkxc
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c5a77c202aso4123304e87.0
        for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 22:25:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798525511; cv=none;
        d=google.com; s=arc-20260327;
        b=XYpdIPihP/tQM5NeHfXMx/bfovDKZuqKo7j00B/CcVQB7xpgdYXwP2aci/fryc7P4k
         2XvhaUxVZOii5QGacpSxfB936+TRcC66d6GI8ppN31udyIfnEXXHdtF2KBJUKnlTSzoa
         uuNCh8qtdPErXIfUIjJoVylS5fgJnXVmVlAPUow3Nnac3CpqAuYerBc8fWWuTVcgBXNM
         dV/iS/N2m2N8g7c0NCD7ZVmxswkdDLD/71onkxgFoG2iFhF39FFtf5QpIj+ESQThtyNP
         T+S0CGzbP4DyC7klLLBPQ7MYtBrCxMQn/aBZqkJ2jdxK+SBBTICIMQeGA0oXTRrD9wa7
         F+Lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6otE0tkCJEUf4jkPF4JRZFpCbygXA8MLdlIbmD4O9II=;
        fh=aXUKevqupi1WCSJN/mYd8tSMUFxTbk80cNYvCoz5yVI=;
        b=WqAiMhss0xnlUhCp2jkneCuzyLFZTK/pVpwwEfhfx5HYT7yHygUDKhwvnaB4kEcvpb
         aeEmbdOMhQABbvRHK79wnw/plhQUtsAxoKMieohob5mSdTNnV1OUY0mF/ZeXllApUrMj
         Y5b2H0oPrWDhK1pL5n96y0oZbLAaQYEGO8QENG0E6eMxKU0Y3/OqW+QPqX/GUY5gYGrp
         dTEVfhw3jzsfQO9sm25dxSJtu+8o243uH2LxRTtv6E6y8Nvvp42sS4zCjj0OlyjBd+op
         o9K0/fhjWlQa5JfCW1d4+OZoFUmUkZkTXU3b0GF93JbDYmPoFS3VNkiNhCv82vOO+JPy
         v/qg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798525511; x=1799130311; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6otE0tkCJEUf4jkPF4JRZFpCbygXA8MLdlIbmD4O9II=;
        b=LshDIkxcHZa9otdgAXvwn8SAThoH7fUWEOGL7IWNqYu3YIG7Oib3HUjDmB2ooipit9
         MY8wwvrU2dE9tf276CIjbqXKtib3pLqOYT/ERNkclUfPpSa6PzQLyamEhz5qcEEHnA1V
         JDSQx26yXT6EKK/Ycjf7/gePEnmQP+Go6NCRJuuoZ6DsS3WJKaBoiCPJyVxaWjxJIUOF
         DJNneZqI4PQweoX9BX8p6X/ZmKE4+2PmcaZZzWZWN0lBJ2Vf1QSzDBHsEiWkTrBW+ckC
         PDxZF86vTyBQZP8dOq0JKWOKMmSRA6gp3TMJILwirXYWlSpCD5cgDQlj75i4PwHWuedR
         mQCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798525511; x=1799130311;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6otE0tkCJEUf4jkPF4JRZFpCbygXA8MLdlIbmD4O9II=;
        b=fdeTHs1tlH5KjdRlt1nMmLD0Jrak9VGL9IfFvc1IuoNaLw6uKrge+Q2q4KzrOFrDPg
         1O12HyyzL9JCPvjgnuf0p79DBwD7sT8PXnApjazABRaHoKRkPx49u1DKgW/ZZAphb2lL
         ct61NMKCOmPcBo4HXXhMi67kMFfRnudCjxU6NQtYI8unjA9wzYzyQIYiSLjXPjrJOsZV
         1KCXJjIIzoxb7GAveSzevyi8cg9YBXDrABuHjt64Oe+UW4WGU142J8U5lCKz7q+n56yK
         p6VaKs1QtVhvTG2Ee4wi63UcdKsRRydZgFW3MEvAXbvBX79PL6gi193UxzNpmbsxl0tz
         m/2g==
X-Forwarded-Encrypted: i=1; AL+hErGsLIm7BCcEVwRI4DJ5/gEknnPxcrXWfBMy1ez4bevyE4lTMM5CL+UpC8mgtSBzsSTor343U1KoXIs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkCdpcpIW5BxIErpTR/8n+UZADs1rfqZMGPA7Q1HbQDK1vAt4S
	8D32jGQndBTC2KzMTUsLZdRZfQeDOUoJAvqH/ObKwPnFukri27DONNCmOM0H5j5+190ss06Ug6t
	CzgFpG3jj72gcH/eSQmRgqOtMZ/vP+Tw=
X-Gm-Gg: AZFdTZfDMX/RQTbf0fnq2VJ8JhZoO7lhK85PwyUKPB22o+5i21UUkwrDWrX8843sVhm
	+7RYzRWp8QZR4QWg4te0HvcnUdyQWF6kKHVi0GCyRZXJeXLyu8mQf6yBxw07UljZpCsCKMBwBDD
	qrNTIf2gtZve7rpQPGFTmY2fwn6foR/z2EhxMpd2Y0wGs9TaUz5NhPV92SQDUet5av2k8zr+dOT
	lFp1Ro6WUa6vOqCZ8nIiJREVrzmrrfNDgvMTbr99FqOl8bS2zF+M5pdOct5KhtcOJXktD1+BhYv
	PrS61z8OZCKy9285AosRrggnjDFai8FpGRJH4NFB8xZaj+RpMqpbk+K4E3pVsfMI1btfjtlsMea
	+1q+lbh9S20twUqvXcywL1PuQZhHs1LfwJv3vJ20DTVKYKLQStwywUy+RVlT7Kh3OBxMggykmrk
	/n5AeL3BFI4PxBw5ErC4Bur1FYNufXb+Sj1cGtMG6U+nttu2a/zGcSjGyLDUtRKg==
X-Received: by 2002:a05:6512:1109:b0:5c5:7a60:92b2 with SMTP id
 2adb3069b0e04-5c5a3ae57b0mr5010517e87.5.1798525510656; Mon, 28 Dec 2026
 22:25:10 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225121641.64137-1-zichun.zhang.dev@gmail.com>
 <20261225121641.64137-2-zichun.zhang.dev@gmail.com> <20261228165245.0de1c086@jic23-hlaptop>
In-Reply-To: <20261228165245.0de1c086@jic23-hlaptop>
From: zichun zhang <zichun.zhang.dev@gmail.com>
Date: Tue, 29 Dec 2026 14:24:58 +0800
X-Gm-Features: Aa3M54qRH1M9JM8lw4186LKPcRdsePeZgkl4CwhGt7_ffas3T1VSgvbGyi5L5jA
Message-ID: <CAHp7He4NnraP7PL6q3-LsefTE6Myod8=CovCmNQ+mE5+SyK_2w@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: iio: imu: bmi323: Add Bosch BMI423
To: Jonathan Cameron <jic23@kernel.org>
Cc: jagathjog1996@gmail.com, dlechner@baylibre.com, nuno.sa@analog.com, 
	andy@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jonathan,

> Is doing a v2, wrap to 75 chars not around 60. Otherwise seems fine.

Thanks for the review. I'll rewrap the commit message at 75 columns
in v2.

Best regards,
Zhang Zichun

Jonathan Cameron <jic23@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8829=E6=
=97=A5=E5=91=A8=E4=BA=8C 00:52=E5=86=99=E9=81=93=EF=BC=9A
>
> On Fri, 25 Dec 2026 20:16:40 +0800
> Zhang Zichun <zichun.zhang.dev@gmail.com> wrote:
>
> > The BMI423 shares the same power supplies and interrupt pin
> > configuration as the BMI323. However, the two devices have
> > different register layouts and are not register-compatible.
> >
>
> Is doing a v2, wrap to 75 chars not around 60.  Otherwise seems fine.
>
> > Add a separate compatible string for the BMI423.
> >
> > Signed-off-by: Zhang Zichun <zichun.zhang.dev@gmail.com>
> > ---
> >  Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml | 4 +++-
> >  1 file changed, 3 insertions(+), 1 deletion(-)
> >
> > diff --git a/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yam=
l b/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
> > index 7bf8294a8f2e..468c4880313d 100644
> > --- a/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
> > +++ b/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
> > @@ -17,7 +17,9 @@ description:
> >
> >  properties:
> >    compatible:
> > -    const: bosch,bmi323
> > +    enum:
> > +      - bosch,bmi323
> > +      - bosch,bmi423
> >
> >    reg:
> >      maxItems: 1
>
