Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795899623;
	b=JqUOONFZ58BuMNB0+MsiKDWBothThA2pIldaCQFdUKMpyFROnSjkWd9JNes10ErKbAEH
	 Ca6P6LsXio2weXtLNuYNJ01PlnjzmFCt/3yFjtxaehH9NoCjVET6LUNlmi1WKALe2gWJM
	 Mbw0NX+fDEaK7Yis3BZ/pgDnx2gRZU2Z42S8S8GUXcOTVjTYYXj26HHP848JxT+lO+00T
	 53PogkYielCGiGJ+xgdBwLDWO19Z4+aUMxFa1JAukFyoeGW7lciO6ZxfLxPOWSNwaBl4p
	 lbqHPSKObC+3BKHOWqRIDOyM4nRE23pDqDaqf1e3axa1XyB63kxQreNqC0YkZ6JBYSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795899623;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qI0NAapvX4zyD1aUyiDdrAAXj9jBl+6fx8kC5iiqDho=;
	b=n2vtkpvi0LHOKJgz4KtYik2qGqZ5+rVtpaTZFo0whkY8I5k2olVz1P/IvOhUrVSboXn2
	 mkklzRxwM2+rYI9dKOn8uCpcDSkjkbULSjrKGmHvLxUuPyCI3WbEDLg06Raplr5iJYBRs
	 HcknyDiSlvrSqbWr6NiLxl4+143S+4DJBjJ2t7vgJjXBj6lW5RnkDZkQ4M53FzQ6S1nKd
	 AGUROP9v1dwpGZKl77VblPGlYMGs0vwJD3R1F9FrQDvLa3TjADC5uXhbeqjaOs0J3Q+I6
	 a/BD7GEKtZDy0bttKx2akWUONUBjyRmj+yxLZlUpka4pazIsQmDOmYC7gH1VWQp/8DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OOt4H9Jj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65359606A321
	for <linux-iio@vger.kernel.org>; Sat, 28 Nov 2026 21:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OOt4H9Jj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 666701F000C1;
	Sat, 28 Nov 2026 21:00:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795899623;
	bh=qI0NAapvX4zyD1aUyiDdrAAXj9jBl+6fx8kC5iiqDho=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=OOt4H9JjaNL6cK/Wmjn+6WAsaPNj9TL49jnb8EI7pwGLzUQX6YbFWcIEjYpcd4iYj
	 7F3uz0nG5TbzBs4DzTjR8Ev4UniAQ3hja1OzpGq13J9hiwktN71zWue8fPGg8/6xfl
	 Bf+luW07sO295TrHcXs2VaCN5Jf4hbczsDhwxbzaGX+Kc7PzGVkJt/7Rn8d+GrGezB
	 dUF0WuHuBfxCgnKQKd++X/X0Wzz2wmG84Sr1Kayc4V1k7Z+5IX2dU/slkaMJLe34kq
	 QDr0bYt7nwm/lzW4MgdooyF9UAx3YCBPq5xj7ATSFRy2cRPiYWDXoEBaqSC0Gp6HLg
	 Ya6ou5xVZmmiA==
Date: Sat, 28 Nov 2026 21:00:18 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-iio@vger.kernel.org, Jonathan Cameron <jic23@kernel.org>, David
 Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>
Subject: Re: [PATCH v1 1/1] iio: core: Use an API instead of relying on a
 specific error code
Message-ID: <20261128210018.210c9fa5@jic23-hlaptop>
In-Reply-To: <20261124103842.600399-1-andriy.shevchenko@linux.intel.com>
References: <20261124103842.600399-1-andriy.shevchenko@linux.intel.com>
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

On Tue, 24 Nov 2026 11:38:41 +0100
Andy Shevchenko <andriy.shevchenko@linux.intel.com> wrote:

> Use device_property_present() instead of relying on a specific error code
> when parsing mount matrix to reliably detect absence of a property.
> 
> No functional changes intended.
> 
> Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Applied.
