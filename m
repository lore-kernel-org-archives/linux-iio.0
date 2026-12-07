Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796633429;
	b=JKEJ3QJewkMXGWbcQSxRG5z4Dou6dQJU6qhaxdrqhtliMm+MWjbE/TQ990JjM3/IKl51
	 At+JTk7oipPTK3CHlNzB2UnMvxIo7YnPEWW8Xp6E5wCCsibVeW+VmzpUl2CyvfPzQlkFh
	 L5UcxgxYx6jq6AT6FLXXZDY6DUrmCAoe0NmYXu1cS3nXPiaIaelbXeVgYzsPDc+OJI3nT
	 DavZDaH6FFpLfqlurG/2oXGRYGQHEJ8DM0/wD1jzzKmCNhOJ1STY+9Etx9jz1UX9GF8yl
	 W9GGpm2vrtF3vDrnb5f3PG4rBVgzMciDF6RwxzWxCJDc+clo17hDAoM++aEFuG7WLhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Rr5ilkDwn6FLNBDNPHmh41HgMa9tH7KYxdSy2w2Pa4o=;
	b=f3tErH2lUcLQrmw6ZjxMXITPz5TWHnb6MaDHsVSKeiC7RAP8g9QUP8nQK38otc9IYntD
	 7NUehmf4tdXusL8lS8a2kan0dmc8pSHrXb1DK+q0UR20iaNPXjeEQUb/JFY/oo0zx7ceH
	 kKNRGdEamgp9p0fYqgB4zUAHp+0jJXsUIZpmn3diJs8yKXfuZO0hxXnQOnblxtOTGnAE3
	 FGh4snCHDS5wfb/UgDOwMadhUHac5Wzqpe1h3ODTnQOiVR2u/AbqptBXDtnRm00FSTB8p
	 7hEFGB7ZH1AEdqjdERoppcSg9ATHlEHlXLTEBo33PX5vzes3GEPrrOmKOdc44BjnhUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MjxCE3qX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4EBF606A322
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 08:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4EBF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MjxCE3qX
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c54840de9ddso239489766b.1
        for <linux-iio@vger.kernel.org>; Mon, 07 Dec 2026 00:50:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796633427; cv=none;
        d=google.com; s=arc-20260327;
        b=SPF6anZrbxLgI4rkuE7HxImQJ6Vpz2qet6JcYdCiGEurOt91d0nzvI/N+r5lOx7Ono
         uXvP4AeGSPw7fy+Kp8XXaL/lCJVPz7hYbxBlu/oKQ2QKwW+4D3tNAiwwz6chL89g7xFu
         X/vUlshw87lzE8wJVBfclWjOsfx8kQXVjvvOkqiSSdrM66rJryLK+0bJuP1sHvRQaNFT
         jtwEY5SIOagiHLKJb4qcxYizBqEg8NjzNzBiMlyunegUbInCk3ScMhAchMRZpgR0b8c1
         5yByPHxCMLnuwOOOjYU19eE7lBaDt8u1UHVQj4ehsxt4fXRb1wKdBZtQWT8VO1aOxqui
         CZJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Rr5ilkDwn6FLNBDNPHmh41HgMa9tH7KYxdSy2w2Pa4o=;
        fh=xI3Ip//ymcMvTA5LSQmM6iOVbuLuk4QFIB1cHdvi5nw=;
        b=mYXcaLAcIHTXfTR+7UxfWcthTqUkkF99FNTRSKvefbDYl+YAPUPYENIAwLxMglNe5O
         GmXSy83eFGGrGqEvtWEQwMltmLT+gtTE4Ow18yEEMdJiS4+/sApKgqJMX5pmpDpH+C0k
         wtcCUi9NbjJ9KRoWGVeRhw2VTXztVhzBxQ1Lsxsvo+opZj0NAgnVty52Mnt+45mOkyJy
         2JYrLWaFbgVUzJVrqBov4M5LQeYLkW3wNuzwOeMrCqMSaUnwD7FY1xkVtOYS6LXIuH2B
         5ibPItZhUVyACcnuzUur6ttiiJfD2hdj+/G1a9NQjU3KeLkwslcB94P1n6ahjun5Y0Lv
         djKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796633427; x=1797238227; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rr5ilkDwn6FLNBDNPHmh41HgMa9tH7KYxdSy2w2Pa4o=;
        b=MjxCE3qXToMJeNG69+xsQgxyTF4VFUlF747rocVHEKVlth2co6hRgnivw/Mc/XOgul
         cQFaOpP1IAhferhhdv8LQ0lgO2TVstELux9FYyNjvnMVfkYsjqiKN8hczRAFCWvVBnNi
         TdMd14dq2FZ+kSfRmVb+VBGHk4vPRNIg1PaooWW/qsKqfJiVJkRBUrqzHMot2JeJb9ge
         3A7C63sBrRwQsXrJS30zcX3xkeV4PbKmHttmLuGrbM/XsRxgWOSuRuJrtfsA9Xl9a2Io
         vSm2XOttXoMz6PEmr+5u2ICvIsDIzHQQqF0MeOSnWSRieMFx0SRHCqkiHf0HIQFQCPWD
         yKXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633427; x=1797238227;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rr5ilkDwn6FLNBDNPHmh41HgMa9tH7KYxdSy2w2Pa4o=;
        b=0UmK3UYrv1dHkcGvTRuky48D5HvhmInE6wyXsBcrvpckn1rB9MRnJ3M+BGVJdC9RMc
         quspHVBkAB3OS35tBD86r+KxHPkBg8tDGnepje6x96ujuT8l1Zw+sBYyjctINHweRSen
         4PU0sRZfFCocMtlVcJGt5FAa+1GEcMVx+Apq/UhpjSwOYfsHlMuLMVn5xd83Mq/Ae6PA
         246PuuLIsjDopeFaA2SH1Mn7OK6mA0XFrBUXLvyCCfDVLW9fh9HAnBFFhz2XlusOYVG2
         uEHG5wvKTe1NgS5q53RGXvwFKEE3ndvx05DcWq60klfO9i41soiv13UgkrHHuTvf4w8g
         iLfw==
X-Forwarded-Encrypted: i=1; AL+hErGDLbRdAgdYcA3sIsWKtVY9NFSqhq2Shwc8lnoS0z6Do9+la5StlFAUPXM/3aaLOPAl7YrFfDmh8eQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z95y86JCrllh95mEcUYVRy+eqq0+jqGT/4hWo6p7xDKfC7DhakV
	iDjIc3NpS4vWvFai7sbH7WREFdjpaLQabiXphK3V5PmYqe745sqLfT3Z1Ff3bPawvMhNfzsFipZ
	wqGY229V/P0C5el7ICxZ8j9ya9y844UXkR/+4fpo=
X-Gm-Gg: AZFdTZdynpr9Qm+V1zVvcMsMnW/WosdoYsPcPKQAh+TYEIT89xm97H2CHJRjZVVL/US
	4ZUzM/yATmyIeZ0BKK28cOv/nv8u5aX80LeGUTN3KXBGnBlOZZ2bB59awz50ZPi2/9vmLfVdqyk
	ROfjHeF3MtwFsmPhfbZpGxqSGOYQgb+hrql3R6EeyYZVdj68t/4ES8GgJuOrsOCq3vkPba/36aX
	sWcSpBIL0c0sDAv4V+1C2ij6ges9hdn+NCaNww2lSC4JBBZYJ4AnIhYP3c/zNuEUsotjH7eGsnU
	zhluZMCl/6dQ3JbubATgq9ZYEp5wg8UaQvCstDMAcMgB8IDe5ntfnG1Dbq8IMypw8k4wgk+EDhI
	KsucoBDfmFgNLOXjR7di1noBgXzz2znn9EsJkhvtte+lpYMI1Wz1JS7y64M9Y9ERzgwY0RbKYgR
	Vu/UGU+XNuKgtfuwVslfZe4qYxsveO9lEJROwLIyhAonTLjqUeAoo+6yLYtyyhZKqDCrjxYJ0UJ
	XY=
X-Received: by 2002:a17:907:7b94:b0:c51:369a:4263 with SMTP id
 a640c23a62f3a-c5249062439mr847425966b.10.1796633427086; Mon, 07 Dec 2026
 00:50:27 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-axp192-v7-0-0200fc77da53@gmail.com> <20261206-axp192-v7-8-0200fc77da53@gmail.com>
 <axTnsH2GJSzR2I9C@google.com>
In-Reply-To: <axTnsH2GJSzR2I9C@google.com>
From: =?UTF-8?B?TcOhdMOpIE1vbG7DoXI=?= <r4nd3l8888@gmail.com>
Date: Mon, 7 Dec 2026 09:49:50 +0100
X-Gm-Features: Aa3M54oAQ7GdoW-zSTzUx6t9FAqrsZHYJ51udLBtsbG5ph7K33ufQIOfrdXSafE
Message-ID: <CAGj8ho2r_pW2Se-NerE9hAyrZ84NmJ3kMouow2s=bUG0ZBN-6g@mail.gmail.com>
Subject: Re: [PATCH v7 8/9] Input: axp20x-pek: Add AXP192 support
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Lee Jones <lee@kernel.org>, linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-input@vger.kernel.org, mfd@lists.linux.dev, 
	Aidan MacDonald <aidanmacdonald.0x0@gmail.com>, Alex Bee <knaerzche@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yes. The AXP192 cell passes the short-press and long-press interrupts
under the existing PEK_DBR/PEK_DBF names. So the driver still requests
both and with press_events_only each of them reports a full
press/release. If you'd prefer I can give them their own names
(PEK_SHORT/PEK_LONG) in v8 to make that clearer.

(I'm switching to this address for the series from v8 on.)

Thanks,
M=C3=A1t=C3=A9

On Sun, 6 Dec 2026 at 05:44, Dmitry Torokhov <dmitry.torokhov@gmail.com> wr=
ote:
>
> On Sun, Dec 06, 2026 at 04:09:00AM +0100, Moln=C3=A1r M=C3=A1t=C3=A9 via =
B4 Relay wrote:
> > From: Moln=C3=A1r M=C3=A1t=C3=A9 <matemolnar88@gmail.com>
> >
> > The AXP192 has no rising/falling edge interrupts for the power key.
> > It only raises short-press and long-press events, after the key has
> > been released. Add an axp192-pek variant that reports each of those as
> > a complete press, so userspace sees a normal KEY_POWER press/release.
> >
> > Set the variant info before the input device is registered, as the
> > interrupt handler now uses it.
> >
> > Signed-off-by: Moln=C3=A1r M=C3=A1t=C3=A9 <matemolnar88@gmail.com>
> > ---
> >  drivers/input/misc/axp20x-pek.c | 29 +++++++++++++++++++++++++++--
> >  1 file changed, 27 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/input/misc/axp20x-pek.c b/drivers/input/misc/axp20=
x-pek.c
> > index a02cdabcf..739da57ca 100644
> > --- a/drivers/input/misc/axp20x-pek.c
> > +++ b/drivers/input/misc/axp20x-pek.c
> > @@ -35,6 +35,11 @@ struct axp20x_info {
> >       unsigned int startup_mask;
> >       const struct axp20x_time *shutdown_time;
> >       unsigned int shutdown_mask;
> > +     /*
> > +      * The PMIC only reports short and long presses after the button =
is
> > +      * released, not the edges, so each event is a complete press.
> > +      */
> > +     bool press_events_only;
>
> Does it still register 2 interrupts?
>
> Thanks.
>
> --
> Dmitry
