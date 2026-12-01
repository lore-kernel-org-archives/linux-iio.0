Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136856;
	b=dnBUJ5PWemIniikhYowdypTES0qcmN0jteWWe6RUTuzpDxVjy8dY4tBnflxL26xL7EVB
	 m1uJW8kxipqA/dl1lZN4fc/Zzs7RKkfytvpvbMh83Yh7G4bQ++qynuIGA+mE8vYeFMlpM
	 g47K+9riVHoM4PSI1UMTYHjE998cba2LkqnAPds8G3+0upNnkbNwSZf1KSlFekiEyG7YK
	 zEKuoF7BgTedH25+dOiwdTxsoXeeR5B51j7bYiqrPSuY96TDBXT1/uGwDQUi6kVVVOByJ
	 UHEe5K86uiEG8xkUFRqH8xxZkxOhmOzbELTwaCuhIQwV6Vqzp0CXMu/hPcY8W6j7e/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=75ynI745JTh/eQG/NEzhD+/VsP3Y2RgOq2ZkfD8/RJI=;
	b=I7zm11WOYQ5axO6SS3vMJtSVMhv1hn8aC3v2NU3efrIJXS7xp1qti9soHd8E/FQLafUk
	 ETXA2SvGIzVRk34PwOsVgTFZ2PVcJIzdD6UZbEYF0xcQ/H7Ev1bXVl0D2zHirtaM5RLUw
	 Gozr3Gj6IOEEJwgvGIp43leJhipPICel7yyx2JmKTcxaxPE3W6CQ2s6Xpt+x3cuLrKuEb
	 ykNmcylrDd00haWBwiuIkcW53VI9//L7ygVNrCbcBA2ScYrF1LEORNzEb3/MtGk39fEzy
	 9px0T7xahpud+TJFV5Ux/YR933iEx+zK2VSVI3QqJjmVEWqeUshvvbOWuuBjDiLT/lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QGU3jj+J;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E82606A31A
	for <linux-iio@vger.kernel.org>; Tue,  1 Dec 2026 14:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72E82606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QGU3jj+J
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b59e19b33bso1036936c88.1
        for <linux-iio@vger.kernel.org>; Tue, 01 Dec 2026 06:54:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796136855; x=1796741655; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=75ynI745JTh/eQG/NEzhD+/VsP3Y2RgOq2ZkfD8/RJI=;
        b=QGU3jj+JSElhd2Z6e7JD2DWOM75fjTSsPezmCIJi8rHvh1VWg4umXnxzJEbXbpLjQm
         82ng8B/jYY6hlKkCiKMMqUJvMJ5P6BXx2lfhMxn01m2EHgbAgUfAcRVmt9AKaTPTHa6u
         6UsrJ/ABMhY1FS+MxgwhmX0BcS1MTKJt2JCdS3JF2MGif31Y/4zkmOT/um59D9MhSXE4
         qRsJAJjCprcR9bLbnhMKh7pFJ1wjoDxAXwwDNev8OWRDOkolRadS0GT4XpQa2hqhsrPa
         K6uzYPc1vq0Hzcazwdu/0fSHfIKKAaFr+iGflDLlIP1nHLWvezAehHyAfetiuywjHh8W
         edoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136855; x=1796741655;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=75ynI745JTh/eQG/NEzhD+/VsP3Y2RgOq2ZkfD8/RJI=;
        b=VXeH7nor4w54rKDC92elPuAen7OtNX1S0Af0gNt6TR6s4CBNtgM/5cgBnX1/7O6EUR
         QUMvJZ6jCO11fcRDFn1pV+SYLQgKUouvhNOUMNoos+FPaxCwgNzlhjGHZ051SH4TeSFZ
         +QxWBZw7mbLqsZo7YkEye1Y+pN0WDvwOwCwF0bvSOiJ/bJzxNpAsLrLiIlV9Dwtj0Nsy
         +fqhquDTimZNWvm/Cn7F2+oGd6H5oIX2HTvFwjzELZvRBjqGZUQ2FMGGrJH/uPIKaH1r
         cI0Je9eHNgRZBpmwrhVpTAUlyP5az2GkrqTVlWuumXg5uCEZCpIGKtdEjKtmsKb3+bpA
         0apw==
X-Forwarded-Encrypted: i=1; AL+hErHDW3HgavTtx6TB07pFHSVG/I4RFF3u6bbPP5PGf0yfyP8/CfMcJ7P2YivjdWNG5IfDeKY33skoB84=@vger.kernel.org
X-Gm-Message-State: APuU4Z/cZfklqn5nL6gp2TJCx95U+zAuUIT6IEVxU6GgZSQ2jDO6APF/
	m/JWqfOFKAdavHO2jy9PyxawSZJVZtNxFB+lylDv5ayEo+ESgM3rq620
X-Gm-Gg: AZFdTZeTO6CKypt+HJNBVStJbpB/81vnByquIGNaZDAFjnYjjdhIcFeIJvE1vyIl3Ef
	Cov9oIj8V6gwY8FdhyN1ttc569kv18nID6dL9WUmbCG/eVSwA7heZ0by4cy78/h3V/C6VEnqHN1
	9lC197iwNJXEW8LifvCVUvKj+/3Sz38dWQPqcWDtf5nafVwzaPjd137NlHqlzF64yzCGuAHkUZh
	SNbYNw8LHMYkrZh4iFSNBlc9yInRtreWmbtVCaBhQIHwuQGb/EAeW9Aagn0SqYKgQ/iSQDUdHaB
	Bn0dUoEOoR44zfi4dv1TWq+JX147fOPnmkStR48LEBvvx8zlUFLQyJZCSRc+JsoT5BO7gsYvp/X
	wjQzV0ZetV34ofRuPYsI1KalyykXB9OXUM5hkImeN3DclDZc61T3JZHRYHSdYxzbNP/nXwwjQC8
	ywSjgeE39KsGvJh4TLHyiRaWCxlhCFDV981QVc0oKvsNExD6DAFKParezVnv7Luey1sEljosjxE
	VCrJW9ICZ/Wt5xu7WYzXuBEPRdj+PACOSKsJjafD2QfDEf8O6fdB3oXngkFVERr5fO2ZpRJKeXm
	fIEAAUV7Q7vFJfPtuA4re9JDSwq5k89j7kY=
X-Received: by 2002:a05:7022:f513:b0:14f:4b01:40a1 with SMTP id a92af1059eb24-1b5566a6fedmr31441889c88.0.1796136855403;
        Tue, 01 Dec 2026 06:54:15 -0800 (PST)
Received: from localhost ([2804:30c:915:2300:82c4:399b:a3d4:4b54])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556847fdasm95768516c88.13.2026.12.01.06.54.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:54:14 -0800 (PST)
Date: Tue, 1 Dec 2026 11:55:47 -0300
From: Marcelo Schmitt <marcelo.schmitt1@gmail.com>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux@analog.com, jic23@kernel.org, nuno.sa@analog.com,
	dlechner@baylibre.com, andy@kernel.org,
	Michael.Hennerich@analog.com, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org
Subject: Re: [PATCH v6 15/16] iio: adc: ad4134: Support high-speed data
 capture
Message-ID: <aw7f82HWlAxYHVSf@debian-BULLSEYE-live-builder-AMD64>
References: <cover.1792792325.git.marcelo.schmitt@analog.com>
 <129d38f50d44c804d657d067a9c77691ec4b9d74.1792792325.git.marcelo.schmitt@analog.com>
 <CAMuHMdWhgcYhcjyqWDnFE8a-uFpLcoV+4_pNsWuBDyQWB0UXNQ@mail.gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAMuHMdWhgcYhcjyqWDnFE8a-uFpLcoV+4_pNsWuBDyQWB0UXNQ@mail.gmail.com>

On 12/01, Geert Uytterhoeven wrote:
> Hi Marcelo,
> 
Hi Geert,

> On Sat, 24 Oct 2026 at 00:38, Marcelo Schmitt
> <marcelo.schmitt@analog.com> wrote:
> > Make use of SPI transfer offloading to speed up data capture, enabling data
> > acquisition at faster sample rates (up to 1.496 MSPS). In this operation
> > mode, a PWM connected to ADC ODR pin and single-shot reads can't be
> > supported due to that.
> >
> > Signed-off-by: Marcelo Schmitt <marcelo.schmitt@analog.com>
> 
> Thanks for your patch, which is now commit 12c531a201c92635 ("iio:
> adc: ad4134: Support high-speed data capture") in iio/togreg.
> 
> > --- a/drivers/iio/adc/Kconfig
> > +++ b/drivers/iio/adc/Kconfig
> > @@ -123,9 +123,14 @@ config AD4130
> >  config AD4134
> >         tristate "Analog Devices AD4134 ADC Driver"
> >         depends on SPI
> > +       depends on PWM
> 
> Just wondering: as the PWM input is optional, would it make sense to
> not let the driver itself depend on PWM, but only the code implementing
> this feature?  That way users don't have to enable CONFIG_PWM to use
> this driver without PWM input.

Well, I've proposed that a while ago. The suggestion was to factor out PWM
dependant code into a separate device driver file (e.g. ad4134-offload) [1].

Some time later, I then proposed a device driver following that separate file
approach, but that was dismissed [2].

My impression is that the users of these devices either don't care or would
enable anything to use these ADCs.

[1]: https://lore.kernel.org/linux-pwm/51dab5dee00b95018c8bc6b7ef56b9b722d618f3.camel@gmail.com/
[2]: https://lore.kernel.org/linux-iio/1dd07840-9a52-4f9c-8e4b-476232d2d4c2@baylibre.com/

With best regards,
Marcelo

> 
> Gr{oetje,eeting}s,
> 
>                         Geert
> 
> -- 
> Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org
> 
> In personal conversations with technical people, I call myself a hacker. But
> when I'm talking to journalists I just say "programmer" or something like that.
>                                 -- Linus Torvalds
