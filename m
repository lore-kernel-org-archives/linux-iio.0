Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796559504;
	b=t6hfLDLJoyCZRJ1Y9Kg4mVkqLmFJKFnhvrVPWk8n2IBGswynlyZzZu5Tjg85IP6UYnUS
	 aJ6sTRfC3D6paoK16Cg3VfQIDLmR5AwO9g65YGHspJRTdp/DhIbV++hVxa+yXxMzXlXAc
	 NAfrRQRf6MJXHh70yAKBjC6sCZ9ntd4qNVHYk6t9ajQm87EtnAgvYiRDoFrjMifJyzE7a
	 J6hM0t1UM4t3+LPxOHIloiQhLNwxr6slPlqyeOqU/02kPVk4bErCsm5Ql2VBo/Au1ksCv
	 1EH5BCqzDzWAssnhwVDbfBE3BZi78AE3wnz9lM/TLHxyln9fuaWdDaQhfF9JbJN5agw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EyWihO2vw3U8rDEJO2P8yE9E8pezoAvp7MiDBJQ5ANc=;
	b=Qs2NOIVDyoVJj0zecv2OzMA4ucSMY4DKR/iKgipJoXu0hdl+wibdW6SNdMxIXvSuMm44
	 g6XITsDwjaTVPYcCtLXS5UBL7PiXlriKJa9wJHiKOCQAxfMwriNnc6L6xndej80pV2Kro
	 JeGoyXozqgzmCHlGImDQK7doDolsxn12RxsLkjE4CROesOc/T1b2njEpmr0Vkvc5wMiGp
	 bt0zQNG9ABIgIQRjIJLtY42mFYXpYNFfY6Nt2qUoHcZ72M1Kc1S6gN7vohnH1oZiiqaLd
	 /tlGIT4cPqYZOTLfbaTdJttTEMREUzbUb/hBrgXOcnPO+9U+QrxwECk8K/saiPXXX4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ggdnbb6x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E013606A324
	for <linux-iio@vger.kernel.org>; Sun,  6 Dec 2026 12:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E013606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ggdnbb6x
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c1a947b4adso1717990e87.2
        for <linux-iio@vger.kernel.org>; Sun, 06 Dec 2026 04:18:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796559503; cv=none;
        d=google.com; s=arc-20260327;
        b=Iis+vL+H0VjP9kz+H1L+E3a6ZuzPAJLZqMp74/QjxVgOZFzdySDi8hB/vUz8kxuQCc
         0a9IonKPQk6oQ11l2rwb0nMJPoBi0HaH2kR2JYOhrMcVS2d+rWr7ISf3rXIdnu658TPB
         magkagyThtLj27Y1oKVuRlt9HkkC8Id+BvNbPfYuZGXiBKmSC2S6Pzo022Ha3DVcT/Ey
         TWjo9hWCtWH8gpsn0casOfxSbARv+HDlFczEMFapUOYi/Q6ufONr55FZCdg2aLC2YaFo
         Vqn0uaSSis/hXo8sXas+NDscs7sBd8pXOvhVBXMp77bfKYFBF9uEJM2bJsUuxkG2aSt5
         1fag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EyWihO2vw3U8rDEJO2P8yE9E8pezoAvp7MiDBJQ5ANc=;
        fh=jZkvZqIVMEJnDY3Lp+rucRQJ6IEyQhJMIGbeGMCcYJ0=;
        b=Z1nnGLg3vpqKuMn59INqqft2LBVKY+o79sBeADXG7auQELZYHmQa6WFeA7Ot0V2bgv
         UzhB1x6qtnZiiFTdTqz/jN6WNQ+d+GW87mQtrXysiQGfo05c15joBJKiof0bzCDhjpvn
         0YPconSwTnF6CUYc62AR+LQaqxRfHubDkk2DYAYg4Pvke5Ou/RNdsA5hJZB5ySPzkQDd
         LLPZ6M5aeSZ6RBb5tyqpd+JMjvI8ZmOE5YNq9uByBmBmkTNi2pI1MJ1gOJsa8A0/XTwu
         UzIKNAYAlkyDH2wCXWt0HyH/Wj59w+SI/rt+N9XyYH12qymeyzniD1Cqsh+qrHzEcmJV
         6oAw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796559503; x=1797164303; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EyWihO2vw3U8rDEJO2P8yE9E8pezoAvp7MiDBJQ5ANc=;
        b=Ggdnbb6xPXU8bCAPhJuDQkbrJS07+96oYDF/+0MON/vQn/O+PxQHuKrajVFRtTq1le
         BNeCtAA7AutQy1wn9BJHCmDpLck063qnWhi4aW34AJ9bCzC4FWBUFIZZ0i5M7VEtxpmH
         BB8DHfyBil8eJ9DfefpnBNp0YccsXsa1l1NJpVD24diKtri4QJ7bLDPcEq+wA8X59gSe
         +hA0M8o5llvx1tx2ETflvomT1Rqu0+YZO4Kpy/IskWf/HHXWi1J+n5OM3tLY5i6wLNWz
         3psxhDA7lXuFP05dS+5sHZw7WeAeTT5LCPHNSB9fCXKlJm6nHUVd0IKUQqfvyQyboIgc
         VGAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796559503; x=1797164303;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EyWihO2vw3U8rDEJO2P8yE9E8pezoAvp7MiDBJQ5ANc=;
        b=rkc/6t9eixwepMEQSPieZBCMSDsFZNVWPk/j/AiPL5G8GLJs4IYWAqKNzx8neDbHX5
         83hepm1DCe02K5YlkMIl0hiLNS1vH9egZwdwYIoQ73jFUZrYf960HOCUTGO9hs3aHS4A
         Nr6ZAlGpmNElaLJAunPOlMIikaUh9Q/AwTMluWFF5nQ7bzZvyKNlEsl72DE7SG8pZ0ad
         D2ssmxdR18Hyd/dAxdDYHxVbXYarRzzsZAVHE6OnUYdkrg4OHqVxHCtUms3w/Gir38pG
         As8YanC9Iz5n/QKvEyr5o9I8BgwacqQXEzzzv4+4qda947cx7UMv6ViA99r7U7UDFyJE
         3pqQ==
X-Forwarded-Encrypted: i=1; AL+hErHgh09hMluDDKfGu7roLT6SkDc+NiVg5eCCOqQ4I+WZLL4yAxovH53MZL3NQCiS5JK80K4UWlxwURA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2WHxxkRom8tUnZ9lRD7On1fHf1ZJHV9lR3bE42MfUbqUyOJvy
	aiFv+ZzP/I5hkIUPc+N38qs9JpvTekFAebVQEnpU8Bx3eMeBT46cju4QFo71JTOOXZyYL4/8fvr
	e5Ocxd3ZOWZVaUaEKdiMsu5aa2lcA9JVOH/b/FYM=
X-Gm-Gg: AZFdTZec749/ISRovSz9kcS9Qk3Dp7Lm8hgiTPEnkW9XzGpUVzoJ9yGjgoY27HKgaO1
	tKYfsIUtEU8qr8SKyJWTk0Z/RZ4GMSTe5tXqlKCwFF8L3LOjZPqnj/wvxV5YesW5vjxGF9jFf8M
	wyp8DCaBdCw4z3DF4OLkE1dAdvxrPZQeVfQAqxclP21L9gl7Y+EShf0/WmdbSlDXQML/8424cLX
	QQoghw4ib3XUJQR6g2waFeNxPeRfCwa7KPKw2Cw2F9p1htP2jftYAtOwfR1n9qWdIYXJjrTL/Nk
	Zwdo58xtFASgCehJp+VjXLaAKQKFjOcvFD13zoVKA+wZIgsDamcNMtng7pfMwaX+VyhhnsshpFN
	cusogvmXkUKEVEXppUzJ2tRB6lWsmhjeZWOA=
X-Received: by 2002:a05:6512:124a:b0:5c3:7f98:6db8 with SMTP id
 2adb3069b0e04-5c3861e7c86mr1664973e87.66.1796559502580; Sun, 06 Dec 2026
 04:18:22 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129-regmap-kunit-val-bits-v3-0-499917221d04@gmail.com>
 <20261129-regmap-kunit-val-bits-v3-2-499917221d04@gmail.com> <axE_q4lxaX2PxV8U@ashevche-desk.local>
In-Reply-To: <axE_q4lxaX2PxV8U@ashevche-desk.local>
From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
Date: Sun, 6 Dec 2026 12:18:11 +0000
X-Gm-Features: Aa3M54q1SxyxN6A1m-MZfjUf408Qfc35m2NymCANHQGpDDswvx4oCqkO3czF7dM
Message-ID: <CAJsKa+4-mNxO883fph1qJ9xPUKDDQ_NGdwEZBYg5oqay6RYAZA@mail.gmail.com>
Subject: Re: [PATCH v3 2/3] regmap: mask values to val_bits on write
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Mark Brown <broonie@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-sound@vger.kernel.org, 
	Neo Chang <YLCHANG2@nuvoton.com>
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 10:09, Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
> s/are/will be/ ?
...
> I believe I asked for a blank line here and split of the AND operator to make
> it look like the above.

Both done for v4, thanks.

Best regards,
Raffaele
