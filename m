Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797164392;
	b=jvb8izp0tt07cSJvwZRDoRvekhy94qQBKNqWUGNYOkeI3AFzJfHTqEhQ1xb3MNKO0dub
	 dLspT5SzQqjoT2Oa59REJW9asD8WTxFjV+VhH9/mXaSn9PT+0VvsDpfqgir4b5Sbg/+ax
	 uyrmpmFGqPZHkjueuJxSpbYu71zM4uWkGO3y0w2K3Hviv8nr/06LkHnKEBHZkIvypJTlI
	 gqcXdXBneHkDIPMd6CTE4Kho0ue6p5nJ+T0esMO0azjZrxJvfYrffuaZex5k4ZQ+0obyl
	 5cjqTLCvqjf2P0iXJ2iwFu8d6ps0yFjX4T22ZYzVVH9+Q0AM3ML1VkEPqUN6+GymgqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2CoR10T6pmPy3NlfdDa+lkCMYufW4Xc5X0So87ixZgM=;
	b=gof6H3uM6IGlIh+p8BfsZUMGQPpQaQZnIeSGo80usFp86kjrd8ZRv0vYW5ZocbYj79y+
	 Ba/HVO5ASIwIcSu7gLf951wMTqmRhbFYpR5Emmo961akGOjGC1QwsnU7i9IaVOUrmaQxj
	 tWhMVGoXBJLXf87x1J03C0qJRluc0rezBo69zXVrHWGftCxYQpT+YjAa8veOfHIEY4ggS
	 MKkjQFicxEeGzv9bvWUF6idnqhRrlG/510tjQh0OOXMMya1dI2VNZoJCNyeU9Dy0wt9NO
	 PqEbY+9n8/LEx/W0zoJvQdi9aUjwX9uYUj2/GA/4AVyc2n2qHBGKEe3O3TVp0nO9BeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DvwG6fd+;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFFDC606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 12:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFFDC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DvwG6fd+
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3874cf36e63so3663386eec.0
        for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 04:19:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797164391; x=1797769191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2CoR10T6pmPy3NlfdDa+lkCMYufW4Xc5X0So87ixZgM=;
        b=DvwG6fd+zgfahmtp/LUwCX4KQkvD1ZPJjOO2fK5+V99wuSUAzTbtenqA77yBUdXdRC
         e6HcjX1iN3buEV3kQ342Eoc5wrbJqtv6b+i2ysD3t8rifKHU6mlfJeVRMmvXgJEIBv7D
         N99OmmIHhYiuaFj2d2qDtDManCYfKTRX4CEFSs1kICANkoUwO1OeW1u8ycNSBRiIueCZ
         FdMiz+xUdZP0meQ3hz+4utK9x3nentJ7lvEoFjb6W5rO66g54SPeGl+DQ8q2OqvIgLqG
         la1NCullYI67QR1xHv3PBoxrINhL+EkVSOjJ9kiXGnQHVoEvFD1j1oJB63SF7ERfnN0i
         ubLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797164391; x=1797769191;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2CoR10T6pmPy3NlfdDa+lkCMYufW4Xc5X0So87ixZgM=;
        b=HecgU9hUMPlctMT+Haj24CbO/WlA6UEXF8jBbLu2Gk6Q7LLH1tTW+zffMb8PVcKAa+
         Ff6AsdSHtyTN+S3V0yrWphhsW4TEp0kYjH0kqqEbJI3qPBNVQNgvw65+sEj8B1CVlWiy
         g1hIJOLh1okOqCY68FH5H6RvQy3Jb+N070F314XkY/YnyLZzcmnVrMfhmXtyk8HBJibd
         VGUnX9SVvHSX6Q+Ae0r9T4N03/0UilMTkWmcdvajSCjZ0W8d3EGN92QTUeAGR93DjRkj
         HorL8HagL9yFNueX6nVQMcOd1clwQOlS40rfdLUIIWOMoGcbT1gX+Ig/CLksQ+tFo243
         3o/w==
X-Forwarded-Encrypted: i=1; AL+hErHBZAZstK0lwH0R4t8VdAxjOP3zWRb4bs7gU4Mn+ShDYnYQDF3+mFs8p9tmrwdghgL7s+QUx9DdJU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHGbHSrCxFxGGko5eQpzBaOse9iiVTL+SMKJ+efUIQXH+54PE2
	xOo6LaAr5JXU4oYFfNnVaP6xe/sWyW7mNVbuD+gYrTu7e0GLWwGH2lB1
X-Gm-Gg: AZFdTZc6z2ZB3qnylIQO8h6Jg1K4UjYXu0qSAGg8J/EQzZq+6woHXywv9875R49kmoU
	H24cfrNouWvA0vO/zCnE02fll3FajyVSqXdHUA6xSuXYxLzyCrUGNU2a0yr/3mYS+h+5LfWJV3f
	KrGRNrJTrVpwK8vRLTSnvQ737pILQ8wcScG7bObl/1iwrOh0eI8hm5CdI1yWH1t3rg6xYS779gn
	9OKd985IbuDb8JJYGDetrjF5iKdW5QSuHO36xq1nwXmMGpVwq51d7bkDf2xX99aQRi2SXdZ95uA
	CfcYarB4K1jsi+PIfDnDilu06uB7YAgdLa8wqdZX50tFNmlBwJzigdSUoFKNvPwNN3ZJmaThJ0Q
	Q3FcAyZyvQ5ysTKomJSY/bNuUpksyNk0XxF6VHGxLy1yhrnt0GpvnklG6oPm8mlq7Qb4mgqUDJZ
	eNdLim5qePEEBHn9ISp0FBePY6Yx3OiQQisuVSmYTThj1G9xp+feobYEHeb7OSq+9uz3IOGheaL
	tmWSRMAGo5+n7qXYmX01c62+7HTqtcni1uR7pAA6GK+yNEq6LiktZhu0HxHQ0NIIwA2+6hQ0spV
	U5wJzLN+TJwWb2QnQqcXRDRztGE1mCSe+D24F/i1tOM=
X-Received: by 2002:a05:7300:3b0c:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-389fc90eb09mr3843854eec.6.1797164391111;
        Sun, 13 Dec 2026 04:19:51 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm19441944eec.3.2026.12.13.04.19.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:19:49 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: jic23@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	petre.rodan@subdimension.ro,
	stable@vger.kernel.org
Subject: Re: [PATCH] iio: accel: bma220: notify trigger when reading data fails
Date: Sun, 13 Dec 2026 12:19:26 +0000
Message-ID: <20261213121926.420249-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ax6EIT5BAMpcIOEl@ashevche-desk.local>
References: <20261213104937.232440-1-vineet789thakran@gmail.com> <ax6EIT5BAMpcIOEl@ashevche-desk.local>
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

On Sun, Dec 13, 2026 at 11:40:17AM +0000, Andy Shevchenko wrote:
> > Fixes: 5c27f1332282 ("iio: accel: bma220: migrate to regmap API")
>
> Are you sure? Which HW did you test this on?

I don't have BMA220 hardware. The patch is compile-tested only, as
the notes below the --- say.

I chose the Fixes tag from the diff of 5c27f1332282. Before that
commit, a failed read jumped to a label in front of
iio_trigger_notify_done():

	if (ret < 0)
		goto err;

	iio_push_to_buffers_with_ts(...);
err:
	mutex_unlock(&data->lock);
	iio_trigger_notify_done(indio_dev->trig);

	return IRQ_HANDLED;

The conversion replaced the goto with "return IRQ_NONE", which skips
iio_trigger_notify_done().

> >     This is the same bug as the vl6180 one fixed in
> >     https://lore.kernel.org/linux-iio/20261129-messing-fixes3323-v1-3-f01aa73aa628@oss.qualcomm.com/
>
> Really?! I see the crucial difference.

vl6180 returned IRQ_HANDLED on that path, while bma220 returns
IRQ_NONE. If that is the difference you mean, as far as I can see the
return value does not change the trigger state: only
iio_trigger_notify_done() decrements use_count, and
iio_trigger_poll_nested() does nothing while use_count is non-zero. So
I expect capture to stop in both cases. I may be missing something,
though. Could you tell me which difference you mean?

--
Vineet
