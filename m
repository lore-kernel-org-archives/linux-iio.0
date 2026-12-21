Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845231;
	b=rclbrSi2+3RUAaGKIqdh6igenbMt3sKpCML6nIkWL5+uUgItl0GH7/ZqzTL5gQxzgCMF
	 CxaMDd3VGTO+izMpBDOUC4OlHQy0/i17JsHRfHzhUhLRR2aa6Sbpg73cNFp88y7Kb83hP
	 gIHyxmKJFjLcR/LDA858VlfPWNLI4/FvrbBjr0gPHRQSk1jpbsE7j7BCXQwMvL/IrinHi
	 m5XVo6/dKA6EqWXIBeqBqmzb0LGguEzRWSzxXHACapKlEzbV0hWYR/bBKXJa1RLah9pKD
	 hG7YMI5I1HDEU1YNuVMqsCtPsYsEsudsZzokz4ctTvrwoBfHfK0Zao/Hg7sbQzFLwbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=shwsAC1xCX39fj4i1kl0rN5LBnYTFoSaN1Tt55YC2W4=;
	b=Neg/rQMS0GnLLZyypr74MylmdhZx5CXWsd0bIaqTSEWOnAEIa9SN3gdc2zOKPw9dlgQ5
	 0oVI6lFRCkr+3Jv7wWMeIprRTAlSoK3bI2e1/7EkXS9L811wh9mue3Jsq2t7AgfBDUcOn
	 bRe1N9JhiIsyEwDMM0xgMd0Ue2SlY/TPL9qaT5zWTiJvdQ+sumGZY8/Z15msSpkPzijni
	 DHD+HTzw/BzjTvzcDySlgoU3ueLpeEa+D1wI1Os/LqmeGOw6SA6pQTF8MdD9XLWTlWX27
	 OefUSPmbf0t9ki2/GV5YW5rl922iN62IvBSzk3ejs499P0FcuKM1Rhu3IkNCS2scmrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M9MObFg3;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23072606A332
	for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 09:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23072606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M9MObFg3
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33fb4680717so8515264eec.1
        for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 01:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845230; x=1798450030; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=shwsAC1xCX39fj4i1kl0rN5LBnYTFoSaN1Tt55YC2W4=;
        b=M9MObFg3MiizemJ/4pZEswLb5V9u6iqorfEQRXfLNZBP9+fn24pW0Gj89sEfF6UOqh
         SX+6wM7V6CH5JfdMCRD8LOVXIADXRhpJT5Jp7KMxswmUIJHX5FFunFlU33bOXBhg0nnl
         WSHhy1M2/8VQ7wR45AIl2SI1E7MhmRg0Q/ojB+e9cpaLZlgpp6X2XZr5OVjDzlsHYs2d
         TBNn8QoaZ+/ahE3yDEZUufCCcP9tHhWDKAFIoPAopNLnIELFIwYDKsMnX96fWhFJu0Nl
         GvUAphM1abREgF5bi5vylKckRh1L1sWE/UED/OGDDGvl+OjsAUmf+S3l2HtxitLf2GGi
         5aZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845230; x=1798450030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=shwsAC1xCX39fj4i1kl0rN5LBnYTFoSaN1Tt55YC2W4=;
        b=O/heTmKKz46+rZxQJYW0t1J0srK2AZv6EdMf/wLWUf1fgwOEtsC6bbfZ5B7EaOcHKF
         ApjUSG8BQveN4PomwuVatAu++WaPRR1OAIVLFf5g+9JnDECD+/u8FV2ff14PrURj5IlG
         O2p+wPJnvRF7aLO7PYRc6HZ2xkwKcPFuAwGIWfE72GE12IPlcktZ4nB3stA1DMpZeUOH
         8IkITLwPsbDthuY1F3xRydPvMvrrpw5vaKmzViK6wRNqMS12W84qcIAOyI780r/iO5Af
         F4mByjRxNIKzTtKoSe0a9Q0iQcNO3fz50/dX0ZZt9KPG2DaucRcBhvmjGPL28zz+tt+b
         uS+Q==
X-Forwarded-Encrypted: i=1; AL+hErGdMXscu+O46EgfINO0dZOo++lmD2URWDKZtQCWHYPC6U5PpwheAoDUXJwmQBhvYQWbmqw00uQbtgs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRJiGQALQFn5MVatBpQg3biJC0OlX2kqZRqoXWsz+0BAdsn6OD
	U9NAFmH6akOkhebX9HQG5k066o5uPfVrTNaY2DDidv1c1DVvrfIpDMHe
X-Gm-Gg: AZFdTZdWW9tyGX90BwoT1Uc8Na6RHFufxIyuGyzx1gqycZl8fTKuISgiTPPiGfFR8ZD
	uzjoo+ex4sp4pjnzx62PSFVwqlrUHSHOCexCPBumHPmpBaEZyjqG/OhxpzgiI0X0yfeBcWZn1RA
	OvCmAhr8qATFIiK4FSU8nCplBez/+/kTs+/Muk2/GiPGeGBElDo6N6zzSi7sRdLZIDHJolJTwaT
	3o1U2UHjj52Vk4uN2XoNtmJvtLL+SWAm6cGLIX0JxipeYsNdVAFVLQ2nCYvXV6DlS0iZxazhFZR
	SuyKJzYGUEutzAB1fBXFgLZ8VvY5wSrAxT09LQLWhymWoWCiu0fkgoS0j/1q4mvwfHEo9NVL0/T
	m6s1tXv1Nsmn9W9fNMWRigpsGuwzpRkkb3jSc14iEkm7zyhKkZba2wTj1+aKxH8XvPgVeqj7Rv3
	M5KhB0vdcD8Rz953Sr/OJysIGHw5KpR0fH9ca0AXD+hU+ew8VYyzi+xm9IhUVTvR16D/r6XIaFq
	nBg0+vWd/MhXzmAu2YRTxye8gutO3EvgCU6eUVZSbUspHykL0IT7g/YPWfX/qH4x+RJ170wnz+8
	NPEMcdcAYUda61IBQGEq2MlZP0BYM3R2LmZ/r3g0aCeREcbuOU1HMdHxozdblZk=
X-Received: by 2002:a05:7301:1f10:b0:377:678:2309 with SMTP id 5a478bee46e88-38a9a371bf4mr8940202eec.15.1797845230175;
        Mon, 21 Dec 2026 01:27:10 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm12979340c88.2.2026.12.21.01.27.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:27:09 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Andy Shevchenko <andy@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno Sa <nuno.sa@analog.com>,
	linux-iio@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH] iio: humidity: hdc2010: disable automatic measurement with a devm action
Date: Mon, 21 Dec 2026 09:26:45 +0000
Message-ID: <20261221092645.37213-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213105125.235354-1-vineet789thakran@gmail.com>
References: <20261213105125.235354-1-vineet789thakran@gmail.com>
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

Hi Jonathan, Andy,

A gentle reminder about this patch, whenever you find the time to
review it. I'm happy to send a v2 if anything needs to change.

Thanks,
Vineet
