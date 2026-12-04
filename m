Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428149;
	b=Mz5dXsIYqKyPOzAol57tyrgo47CCEM5p6IRy7ZrQjVAOf93Y9y4yCOkpDA89jtN8O2qF
	 MrQLPbA4zTRzD/YYZ0K+BZHGKDRa8hL824sJhzz93iHWNxuwZaops8jbd5G+GInl5IJh5
	 g01DHaZlXexpbvM09SfTgFBakus+Oz3b1SLh3vZlFncu73dmgcf56F8O9PPxrs830eLRF
	 EHDAfi32hUYsl3jT86X1N+uhTqkRCT/3WLL8BnGKfbg20a31qjzayxkwlNQsXrZqosIhe
	 J1sBpjjgzWfnhfmEIpdcAv4byVhJOOepuXwz1IB9shL0sh3+uyKAz/yyYAK7GcavyeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428149;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=eX+6RiIG2IQEbLEc2GJWxCf9kjvy67VWz7aIHIIu8Aw=;
	b=fFW+otDTdryyJvF5D3Ufrg8krEG4nnqtbC67Atrrz165ctdMZb+Ywhen+yJapHNsUser
	 di2gu6L34FyVm37ZM9+JtO+9dqMRHcl8LLtsLid2P8M1S6VXqQD4U8uqPDnhQcTOfsi3T
	 wyHqmTv18LLh5KXB1//w8qdTCoyTQbBcDX3S/gerbmZZTuSj9jOhV+mKkM/NEPCFlOUrQ
	 t6O+xNXUIybskJdmSy6FzHhhaIG3olwcZx4QEKahY3hsmZjjgGK5I6KLWUuHBLFLAHYyZ
	 ZD6nKLvP2awV+lq1KHDfZuRjZvS/SYl+CD9a38i/pjygO72FWNM1Zw+zGNUdDRYYthg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WsMws+3I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56EF3606A32C
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 23:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WsMws+3I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E93AB1F00A06;
	Fri,  4 Dec 2026 23:49:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796428149;
	bh=eX+6RiIG2IQEbLEc2GJWxCf9kjvy67VWz7aIHIIu8Aw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=WsMws+3IvTnKP9TdUfM9WSuJisbSHVuAKcHNzVE3PW+4WxX7q02GPjxQ8EIOazN1P
	 k33x2/9ovR4j927JzckshwixWZPOqiIL94ufOKG+QiGT3Y0448pBLr4sB57zc4wqH+
	 yDvsGdJhgVMvskwjKPYrRsAtrT94nnduQd8z9wEqedfisvO6+CnkZt3aE8rke1vnwm
	 LHiDXREmdJOim/gQIVFZ6jrQ8skaJVronNAc1qrg36ixReXEDNW7tU92WhXWeRWWpR
	 N4gPWMWqA4uv6icnq30pdN1ZjxdGDOOoOxQwChI1+UZpE+9EiSC9E/aLWXeyij2fxR
	 w+JUxz5PGnUsA==
Date: Fri, 4 Dec 2026 23:49:00 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Rupesh Majhi <zoone.rupert@gmail.com>, Andy Shevchenko
 <andy@kernel.org>, Antoniu Miclaus <antoniu.miclaus@analog.com>, David
 Lechner <dlechner@baylibre.com>, Eddie James <eajames@linux.ibm.com>, Lucas
 Stankus <lucas.p.stankus@gmail.com>, Marcelo Schmitt
 <marcelo.schmitt@analog.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>,
 Petre Rodan <petre.rodan@subdimension.ro>, linux@analog.com,
 linux-iio@vger.kernel.org, crofts@kernel.org
Subject: Re: [PATCH v3 1/6] iio: core: add iio_access_debugfs_regmap_reg()
Message-ID: <20261204234900.48885011@jic23-hlaptop>
In-Reply-To: <axMH7IrgA5-_GG5u@ashevche-desk.local>
References: <20261204181105.150419-1-zoone.rupert@gmail.com>
	<20261204181105.150419-2-zoone.rupert@gmail.com>
	<axMH7IrgA5-_GG5u@ashevche-desk.local>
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


> 
> > +#if defined(CONFIG_DEBUG_FS)
> >  /**
> >   * iio_get_debugfs_dentry() - helper function to get the debugfs_dentry
> >   * @indio_dev:		IIO device structure for device
> >   **/  
> 
> TBH, I don't understand why kernel-doc is even here. More I think about it more
> I believe it should be simply moved to the respective C-file.

My foolishness years ago. :)  I've always considered it too
churn heavy to fix that across the tree, but perhaps now
is the time.

J
> 
> > -#if defined(CONFIG_DEBUG_FS)
> >  struct dentry *iio_get_debugfs_dentry(struct iio_dev *indio_dev);  
> 

