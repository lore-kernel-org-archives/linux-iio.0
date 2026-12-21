Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845238;
	b=VAhBfOugXA1HeBXHgu8+jeZGzG+zA0o9LayzsqTpRrGuG0iRQXhU9mpFUfJvx6v2+xXa
	 0p67ptgWoRyz0VBNW1va/GGlrFaUQg9k6aCBW2J3n+Yo9d+GC4bFdQokjlt167snKwkPL
	 EeszXwtabS1IYNcOg7GEx6hwRLVafEgJ7pI60tnScdnKwi+JFznx34VFY3K6+WYH1ASa5
	 Sm226YKjxDnfdoQYPdKVCxP7iDDthj/sWuIEvbGgM4iim66z0lclxtMLUQcA++M4bqEIN
	 xxani5/TQnXrZSqxX6ODYA29WWJKssbBac+vVA0IylxyKV0cUI1lG4NCYZ3A7cYpLMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=shwsAC1xCX39fj4i1kl0rN5LBnYTFoSaN1Tt55YC2W4=;
	b=eSqNsZTTKC5iB5CfSlonhpYIUs7jMvwkYcCtKDqhN5WGv72yGgmccNz5tvQ3/giZcoB7
	 y7g+Hfjy4jCoLFX6Gj3KfUSLCtPVsH2jxksCShC60qMAlskkvTBqttGeD6NFLUEZfRSsz
	 Bmx1O/YX9d0VTx9CCHQxEfK2zsIqEye18LJeNpesSUINKfF3KhR/FnSSpzGas2UpsGgRo
	 119bRyuIfzsh8danz2X/2Xq9fHYEzZeuOybR86KflcdFeTzndsgRqUtDl7QIyiS7VjqWv
	 sWVDziMAtwBrfON2VSC7vlavklrc/vFXykFv251Bt9SC8zZJE+zJz2DTdYZjfZl2QFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sEA3rKHF;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39512606A339
	for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 09:27:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39512606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sEA3rKHF
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ab8092b33so1438049eec.1
        for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 01:27:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845237; x=1798450037; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=shwsAC1xCX39fj4i1kl0rN5LBnYTFoSaN1Tt55YC2W4=;
        b=sEA3rKHF6uR2NoWMnX2f73QJ1G3ZmEMK65pZ0NlarpBOhXeZZ6aPOQpOQxNYN2Jy7r
         e0NBFB/JIqEb0j5IbqoGmjoeENVq5K/R3v4MzOMmwmtxGlfiZkgU4Mc+/iiqSL/M7/8V
         pYnzxSxik2zFBQSDgL1nKbR7IYMosWsKaQgT/k1odCew023asFiFiCY+BvmKU7OCAH1r
         ZIgxrFd6VBoNXjI6C52RXq1+WRiEfrVzio75HVw7yasA73EkSe0FJkOKX7MsEMpUus+e
         yM9BXcBgvG0cxZ3c3qYBeeyt5Gd/GMfF6J3cLO1iTguZtoG4znd4al3uzVvgi3B6NamT
         Uayw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845237; x=1798450037;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=shwsAC1xCX39fj4i1kl0rN5LBnYTFoSaN1Tt55YC2W4=;
        b=D9a7Owy8uzT9rzfR60fy13hcQsS0dDVZKJqSMDu6AJeOieWAgsUGLEdpvbZm/0bqrZ
         BaGDm906ZudIRrAzr3EYNi7Fp6s6X0tbET8HeTn2FkQH5ZUaI9Cpwnbpm/zqrY+zgJ43
         KSlR2jnNYQU/KqkKjAFu1xwbSbO7K0XsTFWJi25bxDvbKdeVwhCpXUxnELWEtZD7iozG
         Lw3jwBqoKmYLYuYZeC4o8soLxK97OuClYabPMBD4TjInwIsSyQJKHymUIVbsTvLf80lD
         oIqfl4OelQtqrh3OUp1kIgx11xaczRIQeN+tvLf76sTkzsRF8WZSdN6dVynX6m0HwL3Q
         4iLQ==
X-Forwarded-Encrypted: i=1; AL+hErEOQAdF3quzjRGRLUNrBVSCCIEtM9mN9SW5H/xMSQq/S/4Ng1Wsu2HxKOjDQnqCZ4D+OYHBEHCs1hg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUAI8wiTDyqWRSN02md/5MjHHpegFSQSBKU7YZXY+Noz77BEHu
	E9IcKjx3PmsiDEDD8EWttfRdwhS4g6cN67ZpGr9oLiKh5R6LX/VPK5GT
X-Gm-Gg: AZFdTZc4vOmXfVP4mMPoRjglTJRda4eKc+4gD1zq4/QneSfqnpBvVdOD38VG3jlaKZu
	3tbHK8plcfTeIKQCcVbkl5FoxdNQ5o8OKFnSqyv7flBpg7Rcyy7JOVQNSzrIYPdxnnKZyncPE6p
	s76yjsovKKHaqmCT+4YuK6SN8Kp5jqpO80gUUDSgwpGN2YcJLX0ZaK5oRIK0HEvPSj/lU5xZFcf
	TeHs25fbSavTObnfnhWqdAYevrS1WiY/P6havTpRH9ZC7MWXf4rNtReXfIOSxvXtzthdgbMBsnB
	pqP1nQUxmCiH/MvKx609AGnOugfZJx83Q0IKXsSX/mZZPUlktU9MLK3lq8z5hITWk++CZsH/W8x
	wyXAnGuuQ0CaVL1lOqfGrnEIcE9tONsfdd1tr2yEEAJXggFfc9st+p+1m95269AVPAXJBSyqjuo
	rCKfKqpymq3tUPD7veQpvieARkUHlOJNgUx0f9cMTgO7pF4XDwcZWzobjQED9mrz1lA3jgKwKf9
	FBrGvG5xs5MtrVde2zMusLIU9+X++8kltAQ0vslsVv6DYbK8+jgVrDP1eK16DOoF5OmqkY3XHo7
	RpQ5v8SZTNXfG4X5KQN9zdJDhSyzDCDzuRmHiF+kMk6SOTt5m50eLqt5/M75ew==
X-Received: by 2002:a05:7022:29c:20b0:1bb:163b:d71a with SMTP id a92af1059eb24-1c1c1fdb76dmr5658213c88.6.1797845237131;
        Mon, 21 Dec 2026 01:27:17 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm22978407c88.1.2026.12.21.01.27.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:27:16 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Andy Shevchenko <andy@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno Sa <nuno.sa@analog.com>,
	linux-iio@vger.kernel.org,
	ktsai@capellamicro.com,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH] iio: light: cm32181: reject invalid calibscale values
Date: Mon, 21 Dec 2026 09:27:10 +0000
Message-ID: <20261221092710.37970-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213105224.237106-1-vineet789thakran@gmail.com>
References: <20261213105224.237106-1-vineet789thakran@gmail.com>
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
