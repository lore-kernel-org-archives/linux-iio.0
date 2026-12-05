Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796514447;
	b=tbqzItm9Xs5t5sgIDN2EYv7Np7bJl9XR8S+5tB5H0ccGpQUpe+Gy0mCSggyNFacE90dj
	 cGR59lqD8z696qY7tGUzb8+NMDAi+aX6Wn3EyPux37D2VUjFfFVevgN05YxOup9l0hyLS
	 blQrFlHiM15dbmkhd52aTYO0jTVjKxgwR79oIWZF9GQHo+1lBtMUnC8YBBwIma/reIZQQ
	 GVCvj3br1XDBSrxMJU4zvydZ0ZVe4Cc90lUrOG+f6PCSx/0tfPsXcPvls7x5MpJc1t5Go
	 wvBh9jh0f0FboYoPcHtI2h/vL7xlbZ2Vxi/b3dq4Ly4uePlBfuMeszzxwPqNTYSjy+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796514447;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2Vij7A8fskdv3wKmsdvD79rkw+tGaHYwJtALkshCv7s=;
	b=vdIUrsYjuPHcRUmrgdyxvQFOybTOvpdMHelXl1tag+ScrSp8Z54k3VlBKUZPSV4yrMen
	 sleV8CtDmc+OpTUrm344v4e///G7TPiIDb8ENYzG22hPPhcq9sIzQIpwBs6GJ3+ktSp39
	 Yk0Z6TuLvWFwfE1xrsJe1uXkw0LBsPfMvRiZQ2EGxlhaVl0g6XYUp172tkCMF6icuaUdt
	 0ck8vDlVX7IauEr/RP1KXljLrcKqSJ5dgHyD4sZpJjmY8UcIpBsWkYHM0jMXIW70ci+JE
	 Uc4NvcVu2IqDAwzhLtV+I/cPHjF8jIccXjf6jlNmT3Hd3qm/gB3Z1TvjXia0xtrsF5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhgzI5KN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8906D606A31F;
	Sat,  5 Dec 2026 23:47:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhgzI5KN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81C3B1F0092B;
	Sat,  5 Dec 2026 23:47:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796514447;
	bh=2Vij7A8fskdv3wKmsdvD79rkw+tGaHYwJtALkshCv7s=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=dhgzI5KNWOf5l2jFEY5A6EtzcmzQKt1KwzON0ACdCU0mIPv5wgzt+iJbXcdUzA8Dy
	 T9FdL+Y3kBP+YR0JHYgjdTYgifnAnXpV3xoFRLeeAhTaV1iHjGzSQCOB1YPgYwlCci
	 s5C3R9t0cfZKoEeJWQdWQ2lUSh/j1veouxLyCM0WPJlBlR8EMSeJlCPZwZ048bYC9Z
	 RWjvq2gEds3/IJ2ELG0Mp9aTmhk02rxVf5JXBC0LVsy4jAk6StVGFnFd64yA1RssXg
	 4+HRUn41EeP74Md/2OYXoPZyBGnu9PbQJZUIY979lsys0lBMSNkHnfyz+hBjcKxBQe
	 emNpZSmoFaBnA==
Date: Sat, 5 Dec 2026 23:47:20 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: arina.kharlamova@mbzuai.ac.ae, David Lechner <dlechner@baylibre.com>,
 Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko
 <andy@kernel.org>, Rui Miguel Silva <rui.silva@linaro.org>,
 linux-iio@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] iio: gyro: fxas21002c: Get the regulators from the
 sensor device
Message-ID: <20261205234720.6d149043@jic23-hlaptop>
In-Reply-To: <axFMr_Re5D01glOk@ashevche-desk.local>
References: <20261201-s2p-lpr-iio-v1-1-dd9309a0c65d@mbzuai.ac.ae>
	<axFMr_Re5D01glOk@ashevche-desk.local>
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

On Thu, 3 Dec 2026 13:04:15 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Tue, Dec 01, 2026 at 11:27:02PM +0400, Arina Kharlamova via B4 Relay wrote:
> > 
> > fxas21002c_regulators_get() passes dev->parent to
> > devm_regulator_get(). dev is the I2C client or SPI device, so its
> > parent is the bus adapter or controller. The vdd-supply and
> > vddio-supply properties of the sensor node are never used, and the
> > regulator references are added to the bus device. They are not
> > dropped when the sensor driver is unbound or its probe fails, so each
> > probe adds two more.
> > 
> > Pass the sensor device.  
> 
> Sounds legit as this is not part of MFD.
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> 
Applied to the testing branch of iio.git.

Fixes branch is more or less closed given we are fairly late in the
cycle and I have some travel coming up.  So I've queued this up for
the next merge window.

Thanks,

Jonathan

