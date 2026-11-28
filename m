Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795894410;
	b=PgpTMLj19lEeyEyxBbLwASG9IXvq5xU9tFHMmK7Fvpfiac2PmemJCF8grFB+CxotAMnf
	 8XSp8qG/D0kV2XWhOMr8KK/YollNsrGkG1Cpy4fqA3deoIkCMEjxJ1NXKxmqrjy6GBHlv
	 7Tn9NO8fSb/LRuFOZhO+qrEw2xh/djzjUStY7iHJTXMH+aWlm454ROztTLNhAQHXwegdF
	 YwEIDfRePSfIYcI7kWUGJKQ6ZiSXTAIfP1xF736IE58hdOvnXcsfOwEKE7zqr/z7+2acx
	 GRP81n/eCN7M5DJyFBFc+sUzq2Kyt57qVXbg+SlHl3cKPs1ZKfPfj85f9idgHQLl34w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795894410;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gVZTdzO/K5rGyEW/4iUyLQIkLceoin1ZnWynCBAV3Tw=;
	b=ETg7KRG35GSgFjd0jzB01uYkrNt7brCFgp/1FBofUdFOMet9ClP/njla8i1yY1JX8EBq
	 BXPfcJkZZ38EphLqO/YTikdVW1+IvIKYrKpDl//+/3DyM6RW2hZ5PhFMsDGT3WrXG8IUF
	 5JiIaydgAQr12b5ueSWiBNxaQwmfh9I0rzA6xS1AtGeQz55lUcfi2wQ1SirGoEUhY6vTg
	 eyzcvBUMaesqJqKZOfd9vNC1djqbvdgNpvFaBh08GOQnL7UXUnrBOML2fxeqwpWYnw+9a
	 solD+aHQERuN48BcK+z+uIYK/f/f9Cado4W6aObODrdljDuvxglaJpPNcQNv11AIInA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NxUkYIOr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2346606A31C;
	Sat, 28 Nov 2026 19:33:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NxUkYIOr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF2CF1F000C1;
	Sat, 28 Nov 2026 19:33:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795894409;
	bh=gVZTdzO/K5rGyEW/4iUyLQIkLceoin1ZnWynCBAV3Tw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=NxUkYIOrTetWTqgJFcp0dCLho3dEnsc8XAI+k3I7J5u5YRN+yprw/UCV9Hx8Ngx/P
	 h0nZE1wFVgnD0nAdYdFhHEaNa70qOAbFjXjWhWL5BEe6rNgvow6MaRe1I2WzRTtZta
	 gmGMK2yv6GeOqZJAKlXLR3IwThZzw86UkekvnFlMbKATxUX8j4Rt8EbwRc10Wk512a
	 Re8JHrTTgVx1sT1epaEw4Exf7triR73siF7J0vF63aD/Lel6Ba/+VQZkoxzq5OP2OJ
	 ahh5+sVZrrhnI1IIggyozYrivodL04fXj851YfSXJySSM6w/WivK/Z+MBYYnJV72FI
	 a0SY250TFVzgw==
Date: Sat, 28 Nov 2026 19:33:22 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Maoyi Xie <maoyixie.tju@gmail.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, Andrea Merello
 <andrea.merello@iit.it>, stable@vger.kernel.org
Subject: Re: [PATCH] iio: imu: bno055: restore the order of the gyroscope
 range codes
Message-ID: <20261128193322.7a32cd60@jic23-hlaptop>
In-Reply-To: <awbovcR_uXgM35WE@ashevche-desk.local>
References: <20261125082840.1340359-1-maoyixie.tju@gmail.com>
	<awbovcR_uXgM35WE@ashevche-desk.local>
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

On Wed, 25 Nov 2026 15:55:09 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Wed, Nov 25, 2026 at 04:28:40PM +0800, Maoyi Xie wrote:
> > Commit 399b883ec828 ("iio: imu: bno055: fix OOB access of hw_xlate
> > array") also reversed the hw_xlate table of the gyroscope scale.
> > bno055_gyr_scale_vals[] runs from 125 to 2000 dps, which the chip
> > encodes as 4 to 0 (datasheet, Table 3-9 "Gyroscope configurations").
> > 
> > With fusion off, in_anglvel_scale now reports and selects the ranges in
> > reverse order. Restore the order.  
> 
> > Fixes: 399b883ec828 ("iio: imu: bno055: fix OOB access of hw_xlate array")  
> 
> I agree with the fix, it's unclear in the culprit commit why the order was
> reversed.
> 
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> 

I'm letting this sit a while longer in the hope David sees it and
maybe can provide some background on the original fix. 

Jonathan
