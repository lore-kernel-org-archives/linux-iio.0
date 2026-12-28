Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482419;
	b=wkXVjB73Jf0fO7WxglNOm0YREzgLoA9IKP18x6oO8Yn9PAnLBJlX5nfL9rSZFVYCu8g6
	 Y0tL7vL4VmFsH1Uk+dZ1rFHHe/X2X+918ssp1GsTBDGtS/5CAAUW6YmBNyOhOl9MI6t7x
	 K66R6KbiAm80BI1q7C05lXv/ARNQh9MpWmCQf+FO7iScLuGQzAZG2aWb9fxD7ngz6OQRg
	 3GEsbrXXjtLwdBlwDmuFA4EZlRVkScNlsxLL8j00eafmKoBllMt7digwAsXrVD3I8V0Gn
	 lWd3F2lBbk1bAmA+uztRKI2aoi+5aVJtHIk1IXpQFmCDwyH+AFPYaQ6f2DpkNmaOFlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482419;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ipyBZ13fmhQKC7HDGowEcm8P1tym3alEFxAvhCMspkM=;
	b=ERHBqMYV9aHAW3Z62KQTJTR69lteLETlVSNLtWe2MfrQKtNGNbscnsr9ztnNlYF9o5rN
	 ImIQsdQccQt4S8OF8wyo74VuElM0wOx0qo9p/yVlsJEvAJ6W8YEYpOMdW2r6m9fwQ//Gm
	 sGdEgxM5DmbuWAhSg5xbNJ65NaevPIU7F8+aR0YddUoVYlxxxXdQCzx0qLUvxG+unO1jH
	 KKwqGrGzZNYUz7umgx9JHL/Afzjm4dtHRTZoyuZym5f/+pK3KZoeLqdoAWqZxhErCs5vt
	 3v+Q7gEJclyCvNdqH2bYJRBLgyu8sk4DjKPrmsZf/n1+Kb57QqH9yj9LeMkl0wsoVKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzyJuB1w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD4F606A683;
	Mon, 28 Dec 2026 18:26:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzyJuB1w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E4DA1F000DA;
	Mon, 28 Dec 2026 18:26:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798482419;
	bh=ipyBZ13fmhQKC7HDGowEcm8P1tym3alEFxAvhCMspkM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=mzyJuB1wNgnnk06aKPD3eI1mILsizBJtae8DlXCQt03oc/eTBUJdtV18EYNg8q80t
	 GzkKV9H/LYlD89TCtsRbfqHEHjeslotnXZJ5HVsKVLzEEhlrd1eLz9Z0m80XX3KZVZ
	 1KJUBbl1k0NOSCSYjDl4WNj7Le5bkZ8nrTUW+tlrE6s+RaNRGd8t58QKUUQcPEhhpi
	 hWeYFHZy8JweNiVZpGlZ1M8EBYNYzC6UvpT+JaOJ3KkMnpqarlUHN6YcnAvgfc0gha
	 LP5bkAWpOv2eGvvsMT03J5eO1L4kmsimfXFNJoWinFNUtZBt8GP4Ws0szu6fliZarr
	 2kO6EF0kGaCXg==
Date: Mon, 28 Dec 2026 18:26:51 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Stefan Popa <stefan.popa@analog.com>
Cc: <dlechner@baylibre.com>, <nuno.sa@analog.com>, <andy@kernel.org>,
 <ciprian.hegbeli@analog.com>, <linux-iio@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 2/2] iio: adc: max40080: add triggered buffer support
Message-ID: <20261228182651.075c7167@jic23-hlaptop>
In-Reply-To: <20261222075220.294452-3-stefan.popa@analog.com>
References: <20261222075220.294452-1-stefan.popa@analog.com>
	<20261222075220.294452-3-stefan.popa@analog.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 22 Dec 2026 09:52:20 +0200
Stefan Popa <stefan.popa@analog.com> wrote:

> Add a triggered buffer with the current, the voltage and a timestamp.
> 
> On each trigger the driver starts one single measurement and pushes
> the resulting current/voltage pair, the same way a direct read does.
> One measurement always converts both, so both are captured on every
> trigger and the core demultiplexes the enabled channels.
> 
> Reading a raw value, and changing the current range or the
> oversampling ratio, return -EBUSY while the buffer is enabled.
> 
> The sample rate is limited by the I2C transfers and the conversion
> time. Measured on a ZynqMP based board with a trigger faster than the
> device, the buffer delivers 136, 131 and 41 samples per second with an
> oversampling ratio of 1, 8 and 128.
> 
> The device's own 64-entry FIFO with its ALERT_ interrupt is not used
> here.
> 
> Signed-off-by: Stefan Popa <stefan.popa@analog.com>

This is dependent on defines in the previous. Ah well, will have to hold it for now.
Sashiko did have one bit of feedback but I've not really been poking others to do
that so I don't mind you leaving it.

https://sashiko.dev/#/patchset/20261222075220.294452-1-stefan.popa%40analog.com

Anyhow, I'll keep tracking this in patchwork, but if it looks like I failed
to noticed that the fix has done the round trip to be in appropriate upstream
for a while, feel free to give me a poke.

Jonathan
