Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640293;
	b=137FNZGS7qiY7LrPQieIY7IIyNl5MBethok9HGC7QSgwNAXzhBbrLPS+kUrv8q2fpzbQ
	 5tdCT66P1X2nFP8wz9/lJOB82Q5Y7GTdzcuEujcubUMa+hoFZTgjg9YfHuPz8eRKN6L6T
	 KybVxy7G9ABt9Yx9mUbb6Esghgqj4xHQ+sM/XyQrtvWL+Lfo0Jlk9qNl0wpoyOOZBzKUW
	 /u6TDXgHEZvmCK6ReJ6hTQQNjrDniVXx2FZHD8fJ7w1p/vgBCwBm2f8Kp85u/xRXy0mJm
	 DsaX7eGG6jAIWmyvCO9IImrO2Am2xceQ+t/Sfkmq1LPOdWpzgJAObFdqEazW54g7qow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640293;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=SlktvIB4w+cEvPrxnwgAureN5cZui349L/kIx3C6Ha8=;
	b=PUIs9QnlJZHrC9Ryi43gI+XYaC9K6gP9AWsLStt/lRS3g9ETNnm1pht3W6Pwb5xwGjE0
	 4qZnPlmHwPWIX3kg5tn1Lbnn3tLmW1fTmILwHW8eKfxsMuKJQ8WiS6eDEwF6vCtX16max
	 +pKiZHQ6mxXqtyXJMaId8cME7CDvhkxIciSnFaOnv+AtOiV0dP9wY3cLkUqPGH7KyVo8L
	 16YW0yKtgbMhM+JPEwHl/XpOAPziCWVAZLZDhKm2h9noGoDyvr49+CC+ZRpu7XH+mrbKq
	 Rpa4n8i7INOU0YyGruEVppaitZA4kK3LDcqM3F17B+TA1OucW+zlqg0z1K2gETdEKdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VO4utJcI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9CD7606A31D;
	Mon,  7 Dec 2026 10:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VO4utJcI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 738371F00936;
	Mon,  7 Dec 2026 10:44:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796640293;
	bh=SlktvIB4w+cEvPrxnwgAureN5cZui349L/kIx3C6Ha8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=VO4utJcIlphg5HgCXpdivL7OahFos/UoTkGuycUB/J0pmaJG8ShPrmja2NcNDWdfr
	 Yt1U+R5eVzqt4NA1xpBoGMKr8RJS/+mZfzxLjvjAoR3GfnxAzF7R6aG3kW8Sd3+Ccu
	 ZgJpCJHldV7TKCEr1eDYwMZBMIHSF0QUrLGpuepKKzI8nrYx5qnjIT/1LBqoIkk9yX
	 RRgaJy6D6GI5+e2WzPaxKy7x5GLmlrWkvLWCgV/A742adubsyXzsITTZQss4JBtif8
	 reWem1MqQnGL47AQmORye19rn1fnsBsGllGFhzPKauEesxrHvf6HGC43RiGltwyyf+
	 pQBkGed6+QBvA==
Message-ID: <0449476c-fba7-4c0c-8319-a274bbb5578e@kernel.org>
Date: Mon, 7 Dec 2026 11:44:48 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v2 0/3] iio: proximity: sx93xx: reject fractional event
 values
To: Arnav Kapoor <kapoorarnav43@gmail.com>,
 Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@intel.com>,
 Gwendal Grignou <gwendal@chromium.org>, Stephen Boyd <swboyd@chromium.org>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261206160718.219937-1-kapoorarnav43@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261206160718.219937-1-kapoorarnav43@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 06-Dec-26 17:07, Arnav Kapoor wrote:
> sx9310, sx9324 and sx9360 ignore val2 in write_event_val(). All their
> event values (threshold, period, hysteresis) are integers and read back
> as IIO_VAL_INT, but writes are parsed as IIO_VAL_INT_PLUS_MICRO, so 1.5
> is stored as 1 and -0.999999 is accepted as 0. Each patch returns
> -ERANGE for a non-zero val2, once at the top of the callback, so it
> covers every event value and not only the hysteresis.
> 
> This is the follow-up Jonathan suggested on v3 of the gain/threshold
> series:
> https://lore.kernel.org/all/20261128115534.558478-1-kapoorarnav43@gmail.com/
> 
> Changes in v2:
> - Return -ERANGE instead of -EINVAL, and test val2 != 0 (Andy)
> - Rebase on the current iio testing branch
> - Link to v1: https://lore.kernel.org/all/20261204163201.924347-1-kapoorarnav43@gmail.com/
> 
> Compile-tested only (W=1 for every patch, checkpatch --strict clean); I
> don't have SX93xx hardware.
> 

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts

