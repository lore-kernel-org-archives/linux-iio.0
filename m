Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795953592;
	b=zIJ0vi5DQpQwPQyYm4mJzLoNH6XRZmxAAyhtG3QjlidgKAj0wxqmwMDlHCi4tUMmbHn6
	 9pbcOYJ+0/lRTAteyWAJdYPOCKgaSk5NvDNR+qivY8nfIAScg4P7tC9xO3JYziGJCk0EV
	 qEuIT/lxwwYBihhiOC3RMh2Cify50qfE6joI1XE50OA0p8Prg3DA5u+WhqngOlE6hOkPi
	 Pb42BfqfCLHsY3XBIsdzltskpZjse/Le8s/qJlxp9TyCMNDxvMfXd4z0YOkvOnbE86GJk
	 M0e8RwghoIyrNZb4VjVaDVpEuuw5nBgDumBnSmoa0dZrLAzQgpP6v8vcd4hXMoxdmBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795953592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GS3heTgZjZNIzHWC8/h+p9JM76kKPoxEPpKK70Wvii0=;
	b=seT9V8an/TwnohFBc1egrSkjC/Zc0aNGSoj+SvUYRqBomLki41RLvEkDAdm2E3DSuXFh
	 sdy3/RuNZk6xzPiyqJAhPi6VTLR45chniwRdrL0dSKRsH6X2jOp8Ge29htBDKa3zGarf/
	 DTvSn/lf5Abu/LEaIKOeA79g/7BA6rgSSEJdJmTQmqbM1UmldcebpX9bb1mkQXdsm90Lx
	 UgLswXgi9y0WjeaV7zYvJjpUeZuZdSkIZi8OJXQqspwfc42XazDx10DvDyVMS2DBJY6I9
	 yessDq1wq4YfyRQKlRN8rTqL+4BSNyyzspzgJvQatd9/GuMgo1OVxmsE69MZ/mMW2nA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i61B73Em;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46236606A329
	for <linux-iio@vger.kernel.org>; Sun, 29 Nov 2026 11:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46236606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i61B73Em
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3ab4354db11so94425171fa.1
        for <linux-iio@vger.kernel.org>; Sun, 29 Nov 2026 03:59:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795953590; cv=none;
        d=google.com; s=arc-20260327;
        b=sZUB02Dwawa2tAHoTGebFxAdJv51/6EBqRPidT5coVzTt1FthQO8V6c6RAI3p8f3se
         /libsVCx7jqeOBoqznseu6S5dUatCk/gofkAAnokuQC4PvGzN6TmFIO5zACN1zcqz0eZ
         OXgE9py0DBcMAocuWbhD326cwji/EqtkFE3yk3N88tGfOeuWuAxmGTwG4zD7SF1Ox9YC
         v/ZFsxK5CElWS8dJJmjQ00bQGSLkVp1XR6URh6bvuX375eSr0NJRcuRo2GCcYW7LkDYz
         +Qjxc/Pt/+2q/cb8YgDuFTAqVvm+mYOSewlPimjLqtN8K2j9G/zD08JYOK/xkB1twTwT
         kclg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GS3heTgZjZNIzHWC8/h+p9JM76kKPoxEPpKK70Wvii0=;
        fh=8SoXjEYX7I914Szbs0QNbAYSLiRCO3hD402rlvGKkhc=;
        b=OgDRzUfZ7nQQPK3+7L3hAJTNJyAgRUQR42Wu16Yo3eVzkDONQ9oWIqR89Jdwm+KsP+
         zaL7XSrGCHkTPxt5JYx2mEoZwv3YUQ+Q4n0ccpp7yncYnGiBOK0n4x9Q930A78P1Ws2l
         /zLDzHJ0QSE7Mn1ggRrDPnr10i8aIb0Td19jujfnJLG1Fj08FJSbHgVMi4eAtwf6KPa5
         i4bLomQItSjoHoYSosCZOl1e9iteV9HV0TEk5jvJ1wRRgrz6uGwlL1KRdyJxvk0crzZR
         dEABrxh1dW38Q/oot9Rs21S+AzExWBXiOA/vg+AYE1RKdldNts+XVJ94Vyw35EdA2cnX
         aFKQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795953590; x=1796558390; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GS3heTgZjZNIzHWC8/h+p9JM76kKPoxEPpKK70Wvii0=;
        b=i61B73EmDWizOJCAOhjV7lqx9LUQP/wADV6ozCaad2Sw0TJ+yJCRWnY9W/ywmn2m50
         py04A1M186B3/nf1XZS0pFHaN1Sso5tT27RNaL1wMyLCd4J+rfykH+nd10x+BxfNbjGt
         JpFE7Yi66nLF5jrM5NdtAoxSpGYEYXmP5zGqgbXGNGQAijUcIaWEzhfZmQLVmMAtoLz6
         ByM67awiuWc84hFQo/xXW0+1iayK09dSilG1rX1IsfAm58bO9i1LQm/s7d8DCJjZ2bKS
         xUycaMvOSfOeT7TdvaJILX/U7ASsTv+hFRV1qLH5o0jeNwy+XGaNAhMfbehzK+0rT1dG
         pNfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795953590; x=1796558390;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GS3heTgZjZNIzHWC8/h+p9JM76kKPoxEPpKK70Wvii0=;
        b=F0v41yvcR4Sj/5REYfLPEFA+eWZgXyAWcIOuG/wm5xreitF7+4cIQA+b/k4r1AC1AC
         a78B9h7lYZLFV67uEfyVbVzLZX2vlgw5KDKAOjCJdFnB+XnQczFEFBvraOBsq+lsWuww
         yh5T1S6/ydgPKCuAB1aqY6/o7VbxDPfhpCOjvqvVrulK1LDUC8hhhGVS+ly8tJ2VDUSC
         5F4vdw2vJGMiIvtBKqGMX08u65W8nVmpVURHw0IIxeAe7BM4I3GymHI1KiloTi0AFZCM
         OPIXcBA/acN0t/ErepKWupCWY+6DtZozSTCk4K6yTIZnXnwqTnwcji7Q8AEy/AyH5Vld
         ousg==
X-Forwarded-Encrypted: i=1; AL+hErEBHHcQtOHFUH9fJ7krqwrr4xk2ZPohLACOTUAZnMWTN96iMuQD+6iUm0db+fi63wdWh8X5wmxWHIA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TgdwFKwxmYPAh1yEntAmeAYvXJGZQ5Oo3Ifwu6zXh4jCB1jkl
	J/zGcpxr3LyMhrKaOFADDBT9ROvSzkHUrS+ATPqfTnH/6o+qbNamWLMrbmpy4t/sEuZlhAw3ENM
	zGyRK1mrLjcmtR5Y/YcfOsicJbx5z4Og=
X-Gm-Gg: AZFdTZeVDWZr9aCcSJ5A5lsscMrRFqL48xZZ/66RI0HuMAL28WEL4UQub6I0zG79ToE
	W9Mj/JkMXQe4v3CNoK5HET9g7SWqss4fSAFDnj5/zUfSrUhesAGBfYwyMqn9uPX6FLmSfvRgvS6
	ft5pOChyrXhkKoWI4KGRuRUxVCYGD/Oobcp+K5l2ht8ajQ2s9cwHx7JyVNdx9/Jl4BqhKHRggNM
	AtpSGcBNlEFYWfBCeQHoJ+9KSvy6VwbqMNbsKjr9YFbRqvO8rKdPcIh1zLDc3DexNbsZmjKTGwG
	5FyjqkRUd9Zcyb1oGLyfiVzc9yfvaDQB9UXR2bnoOHf0vKCuVB7VBJ1wr9KqdKWiqC0XOzCKO6F
	TNf1U0KVDhNyPocAd8mT8bklsBzBwNDbmmBY=
X-Received: by 2002:a05:6512:400c:b0:5c3:3a8b:9e8 with SMTP id
 2adb3069b0e04-5c33a8b0b9dmr2673718e87.63.1795953590261; Sun, 29 Nov 2026
 03:59:50 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-regmap-kunit-val-bits-v2-0-81db3b79cd3f@gmail.com>
 <20261125-regmap-kunit-val-bits-v2-2-81db3b79cd3f@gmail.com>
 <awbk6Ah554O_Nxg5@ashevche-desk.local> <awbncgC-qNTtr_ID@ashevche-desk.local>
In-Reply-To: <awbncgC-qNTtr_ID@ashevche-desk.local>
From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
Date: Sun, 29 Nov 2026 11:59:38 +0000
X-Gm-Features: Aa3M54pJNmGL7GNHYqoU5uZCBv49Zyhh3_DEdTI7G-WK454LKrd__T2-LMUzvRY
Message-ID: <CAJsKa+5dvApyOapLg0BU2mBiyoOpNUcK1kSJift4ofiu0j+Mew@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] regmap: mask values to val_bits on write
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Mark Brown <broonie@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-sound@vger.kernel.org, 
	Neo Chang <YLCHANG2@nuvoton.com>
Content-Type: text/plain; charset="UTF-8"

On Wed, 25 Nov 2026 at 13:49, Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
> > no? In other words, do we have cases IRL when val_bits > 32?
>
> But this question stays for this check
>
>             config->val_bits < BITS_PER_TYPE(map->format.val_mask)

No, I could not find any. Values are passed as unsigned int, the core
formatters and regmap-mmio only support up to 32 bits, and regmap-sdw-mbq
rejects anything wider. GENMASK(31, 0) is also fine, so the check is not
needed and only val_bits == 0 has to be handled:

if (config->val_bits)
    map->format.val_mask = GENMASK(config->val_bits - 1, 0);
else
    map->format.val_mask = UINT_MAX;

I will change it in v3.

Best regards,
Raffaele
