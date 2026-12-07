Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796602236;
	b=jIwAHIBb5YtHYqqPZxtgimVw6t2TWR0GqT25rlxeCpZU8tTeSCKYZStykMziLfNx9Uro
	 GzLFRqkBfYGtUzueaVyEq3invmygjxJnd82CUayidJAMG33fEUmSBt3aD+FAKlT13IWS1
	 HbAz186scFZXe+w8caVM96IDjcr/xqpStDQyCOQmXuiDnN8u1NmBSZ07z959miRIA2djg
	 puSrmBP7+lYFij1s00v78O9BBBIKrKbHmgAe7TV5y7ZWm3BKECPptgkIzL5hcugEqCrq1
	 CZrBjf7tQ9ok9MgdDw4dp5vMp6ozL4pBwYXpfzo/WvlTX9wS9nsqOkYKqAe4XEbqKkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796602236;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dE01gW4yYrNE8yzHdZb/qVjMVdVc3u0NnKvGcNiTZ50=;
	b=w+cpNH+POML3zTEd1odD3B3qOGSYiFdBTLBT8S6PZnzm4nqUxfidpLJJa4lQ4RPjGwhS
	 adQh8dz0bhNjg/JE5Rxx2DQlJIXOQv6RwMpRUxM+G3W5ypavvoSMdZu7cHdnjoHcLU215
	 Nu+2dRZmMU+j2UBXQK/V0kCeDPH8GgC/SopBfZ+VYukF0SKvTGNcvGDmOFi8QwKKqjTFy
	 GEoi3mcyTwCTTFrG+f8aAtSjeV9E0rDPyHYYFnlc/7Gdh7vvk4Qyvdlq+V/G7yhl+7Bo+
	 Qy7MBzp7gWgzaRdUxPdQxpN5Hi7LbSaDZ46oObbldk2XTcePKBsV6wvU7Gn7zaK7YwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AghRmCyB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7012606A31F
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 00:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AghRmCyB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C67E81F00936;
	Mon,  7 Dec 2026 00:10:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796602236;
	bh=dE01gW4yYrNE8yzHdZb/qVjMVdVc3u0NnKvGcNiTZ50=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=AghRmCyBSn+NqGYDtoPPo8xOucVwhZ7Ew06H92USGkyuZZZN4+7rPHr4qa7DXGdTX
	 3o4vSL5iXMlbzPvp0dTkYFrxRcDKJrCoUZegiEIGi7vUSPyBs1dneS2bYE04WP8qcn
	 hgMj/xVl7X+mp/ik/GA4fmG9wztIWBf/z3OP5XaJZmX+1wcyjPLl4mXnRUNeGptU6e
	 t+dC1QQ+c2VuaBwKAeIBfucLKEExg2AohRstw2cDiooui5C5HyFAJmdPPLFggvtWB8
	 FBgSRXQLFp9wRO0KKci88F3XyAswuuu0fyJPYKq8F8I/uVFvi5dS6YuNApA42VOBbr
	 TyZYL4LiisZzA==
Date: Mon, 7 Dec 2026 00:10:30 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Wanhui Fu <fuwh1120@163.com>
Cc: dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 giorgitchankvetadze1997@gmail.com, dakr@kernel.org,
 u.kleine-koenig@baylibre.com, kees+treewide@kernel.org, gg@slimlogic.co.uk,
 balajitk@ti.com, oleksandr.kozaruk@ti.com, linux-iio@vger.kernel.org, Andy
 Shevchenko <andriy.shevchenko@intel.com>
Subject: Re: [PATCH v6 3/3] iio: adc: twl6030-gpadc: delete redundant
 dev_err() messages in probe
Message-ID: <20261207001030.69c6bb00@jic23-hlaptop>
In-Reply-To: <20261205143623.2692915-4-fuwh1120@163.com>
References: <20261205143623.2692915-1-fuwh1120@163.com>
	<20261205143623.2692915-4-fuwh1120@163.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Sat,  5 Dec 2026 22:36:23 +0800
Wanhui Fu <fuwh1120@163.com> wrote:

> twl_i2c_write() already logs error messages on I2C transfer failures,
> so remove redundant dev_err() to simplify the probe function.
> 
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>
I didn't see why you don't have Joshua's tag on this one and b4
picked up from v3.

Anyhow, series applied to the testing branch of iio.git.

Thanks,

Jonathan
