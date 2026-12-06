Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796523335;
	b=xNkAgcGXKQO3E/CimpOuC3nrX8lQn7OlBf773LUSN0GmB/cUN4iv4c/n0UicUD0uAZL8
	 TSXGP4kMkhip9+qji2btHwiisnLo0hww4EiHhJMb2r0Vycegd/5/a/fZOH/qjTu2wK+YV
	 iMX6OW5hEZMC1l6awWPSS9TFld7Q4aAj4qxaSYFxJh5Zk5EjwzBUBmpA1Zz2+1QhTZkNj
	 +w+9hJfygbN7KIX6zxQjxyzIIjjGWxyZ+NPuNFIDCu48+bOT1O/ACs/61YvvrRJT+aPMn
	 o6KngwIdgv+LYOGAwzrdPLV/nanGcJoe1xxyCFxmoH4GDmysEMZl9o/phgvy/5mu26w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796523335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+mnkn7zPmHBZDe3hkl+s4i1dPcccozTC3tsbZ0P95iE=;
	b=0uHECaQM/8K/setme2YICVhuQ2RvJBrVuKYrxAnVFYS4ozMKknG2l8U2mSuA8QeHJhf9
	 7VG0Dx3SwfzRNjzUhKkkPufRgYvGBCxc1mAttf6sZ3i6b+Y08cYggnvTPvkXNE8irK5AE
	 L+P1f1uiMxinDb5eGG9B9jFu6MYsW6A2DnRVnTeF2p/YJesm9QffpuRCScdSCbTR+B+Z+
	 n4IIvLRUiwIpCkc2bsXDeoZ05D6D7c+AScgJ6XZKtu5BBBZ+NK0zsrADtFgna/A9j8wLs
	 3Inh2pn7g/IerpexLKkSc6ggDSDyXm1WQCVN1YJNVaf0NHBcuRelXH8cqLyNZTKxzCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7BuU2TY;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E91A606A321
	for <linux-iio@vger.kernel.org>; Sun,  6 Dec 2026 02:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E91A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7BuU2TY
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso3604224eec.0
        for <linux-iio@vger.kernel.org>; Sat, 05 Dec 2026 18:15:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796523334; x=1797128134; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+mnkn7zPmHBZDe3hkl+s4i1dPcccozTC3tsbZ0P95iE=;
        b=l7BuU2TY8aC0xOjIS+s06rmOq5cmWSEaxri+WiQHr59634S+b1BIc5ADxLRNmQu9HZ
         GWByi6Y6laH7P0aRHOxcx0vJr0iBzxi5BktnMlVAA/jftEnWuKGjyKWJPNe9gOYHkzG7
         CAik/OwBZN16HIWPo1KHszUOCf71SHKsVyd4IVq7+dgl7j+3zvbEdxLn3TuAVgbDAZ+p
         Hm+pfOfrtJ8UyP3YRC5d71nYNQYvVPb/qAXWv8v3XvtffWNWqTooUfe8bkYWJxfI5d7S
         aWBJqOxCgBbHIi5P6vKX3V3/y3sb08cGAAsmV71Xlsn8qVGPIpe7Nb0IgHAKTr+yBVf4
         8QyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796523334; x=1797128134;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+mnkn7zPmHBZDe3hkl+s4i1dPcccozTC3tsbZ0P95iE=;
        b=VHWasy4p3La0AiSyJJoN+EY5gz7+Gno2UXxbbzerQEofP1fwDhBdFgVBjE2e9bOKVz
         yjSGYrGL15YvP8mqHUPDBqaK770ywuZTQkBWnG09F4ocXAb1socT+tC77HqQHVvBrT1r
         4xLsvtwFN3vJdg2rjNvqzKTN26mf/TXxOs3VJyJv8HcoGm90clsL0P060r14qwLft/Di
         6HjyjXuR9KMDzTizfsaSUIjoXYOGitrFK4I2PRJ8kFifsH67zGu6hA7JjsDabCKkcmFm
         PqjEElV0y6QIlaRshzguB3ngiQabikfQZs2vYDJijftIodIT/PiNt57pB5qFstAeyTXJ
         AtEg==
X-Forwarded-Encrypted: i=1; AL+hErHgoGDJrqO4BABtw6OPXJ63MdKV7zRPmnV4R5Vo4Jc2KeQNOS916VUp8x0B8IvHYQHrq8qtRtcvTRg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmAoltMxh9yC8OZF9/xBB2nw9oY4cIo9s9iVt5mN9t3x3siA/E
	u/USyvPIG33rMJq8n8hjW05nmvwDOq0LlHoU3A4qbrMZYsvsE1bh7V8=
X-Gm-Gg: AZFdTZeAYBiTXMr+fGYXfjHPEf0KTJPY/8iFE5VfDDQbTz7UXt57uK+QwADndEnTHsb
	xbSrue8CThXzP8t88z7tvsvP81Ewd+eA+SW5pLSdtOBc/nMI7RpFVvnkfBCmC1f2gHp4mJrTAwq
	c4SkpB2YOYvH/fR+qvrAJ5pKd9Ng26KVrZeuJB2ylHy0cPdaSiOI1wj4MeDee8VH8sNCLt4eKb8
	wnbJwa9pZ2Anrcpb8RnNaFMlcfPADCE157hl80w/pgBJggEq49BMKDeSIgaKAhXlgAVKpfiO1cw
	iEeYUmLa5fMLXhyIJ6BAeuJjipTzQ3j01KpfK5hLpcrXjadjbCdA8Sr74Zq+z+e3uN0yl2Qdhfq
	4N7X7rLz9qyODeW24yZizbUivpMQouLFPHLVlnxS4g6CdDolkCaVJenn1J45fYZ9wIoAl1pRHX+
	9TMdteIv3Ku/535n+XelU84N9o5vkKZUGk7rPfeJ1DmXoZ5fb27Ywszm1EY8DMoRnCwrcYpPfoi
	vIPaK6wdJJlkR/97qWF/bdDUfRTsdi60cXEba9VNhvPx74KbuTcV8a/fVS8TOxzeN+6qcXuyOQ8
	msx70wdqylBGlr8xSnbl+UAtVjdTJO3rxfO085JXlkFE2Rwjps4BMqjyFDv4Ugc=
X-Received: by 2002:a05:7300:ac82:b0:386:b621:d8ec with SMTP id 5a478bee46e88-3875218f90fmr8161032eec.19.1796523334091;
        Sat, 05 Dec 2026 18:15:34 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([117.99.50.232])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm28483047eec.0.2026.12.05.18.15.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:15:33 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: linusw@kernel.org
Cc: andy@kernel.org,
	antoniu.miclaus@analog.com,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	j@jannau.net,
	jic23@kernel.org,
	lenb@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	neal@gompa.dev,
	nuno.sa@analog.com,
	pv4k@odayny.com,
	rafael@kernel.org,
	sven@kernel.org,
	x86@kernel.org
Subject: Re: [PATCH 05/14] iio/accel: add driver for apple SMS
Date: Sat,  5 Dec 2026 21:15:22 -0500
Message-ID: <20261206021522.5225-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CAD++jLnvvFTbeoLuX4-Pjjn8=weLJK0y1O6bC9MXZP7uSUSCKw@mail.gmail.com>
References: <CAD++jLnvvFTbeoLuX4-Pjjn8=weLJK0y1O6bC9MXZP7uSUSCKw@mail.gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> I see there is a precedent for free-fall and shock detection being reported
> like this in the ADXL372 driver.
> 
> Still I'm a bit confused: is it *crystal clear* to a userspace consumer what is
> going on here?
> 
> Have you (or anyone else...) considered just adding IIO_MOD_FREE_FALL
> and IIO_MOD_SHOCK_IMPACT? Wouldn't that be easier to understand
> that this dubious use of IIO_MOD_X_AND_Y_AND_Z and
> IIO_MOD_X_OR_Y_OR_Z?
> 
> (Really a Jonathan question but I wanna raise it, perhaps existing
> drivers like ADXL372 would need to be changed because two wrongs
> don't make one right.)
> 
> The orientation thingy I don't fully understand, we usually deduce orientation
> from gravity and a mount matrix translating it such that you can see what
> way is "down".
> 
> Yours,
> Linus Walleij

I did some variations of what you're suggesting in the previous version of the driver:

https://lore.kernel.org/all/20261029085504.3547-6-atharvatiwarilinuxdev@gmail.com/

But Jonathan said that I should use IIO_MOD_X_AND_Y_AND_Z instead of custom interrupts, so I removed it.

And as for your orientation question, I can't really tell you because I don't know either.
The names were taken directly from the macOS driver,
and when testing I wasn't able to get an orientation interrupt at all,
so I can't really tell what it means.
