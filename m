Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796432384;
	b=GuuzONDF4IM5q+HGlsyBY/L+4G801BSOCotF0RVysQ01qnI9wqsGs8QduHpwCUpNiR2S
	 Y4oOtnmhRSE5cvRMKoP0iA2CO8zeoM42iU9rKwqKqvyKq04y883FNVkwX2n5DuArCs7Hc
	 v2uJAeeCdqJgrzGAqp8dKgzVsUVD3HFBe7TpM3r+m2LkTt1q3yVHIXcRmoZPUhn7qtl6c
	 QU/I/PBKirplJS5rvbMmJvc47mKQsIboeo7nSZ3gFnnC2abq2VhiEtcXEIHcwBlaC5wfU
	 7TxU/YXlT6SB2zu40n0FwV+PeZdmbk4zIqXB7KnS/JHOx6aOEjPU7FR/2mtGN1XcGYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796432384;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=llTC82nlsY7136wMDBUaL1RW8dv/+t7eYEsiiFw+wy8=;
	b=jdUIpOA0wr4L4ysUHgRg0chnnWdKx8lfCPDfTqVWwxIITJ9Z+GiYkwPlDkwURV4L3mE1
	 enT2tQEYw/XZGrKK3KyahJyKru9dVJMDz88fmIAZYQ6RTloMMOHTn9u7ax8ghMvq62/0x
	 8gjUJUj0G5gLjyqTcLzrxQcPOb8MuKu3uPTIfCQ2fWVcnF5PHboEcX8tY4UFv1XEOW2e7
	 5HXgzRLm5ScwuYpy4d1xX/CJFgrLWz/DFXhH4pqoyucIL4+NPqaL61TaWoKL/yxM1TKAv
	 i7LbgcmgjG15aLqN/gTd9FDTNqA5T8pBWcAC3q1JWYd/qAlrV3Q18KRxPQJUXjIo5DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RDew0pyG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E943606A322
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 00:59:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RDew0pyG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD85C1F00936;
	Sat,  5 Dec 2026 00:59:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796432384;
	bh=llTC82nlsY7136wMDBUaL1RW8dv/+t7eYEsiiFw+wy8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=RDew0pyGlSQ2O8/xYR48huPkR4tb2+DgKdd0QxjKE6fL8tBdb6o/8/IK/zO5BviGH
	 FtK7hZUNj2aothF75pFIvqNEFim0FsjBz6AGKR0PYz2KRQsoJ2DcVv9zp+S4xN/ggN
	 lAayWOgq0jdwmK5yQT3OW7pwelpdg0AIo8LmJmc1ZELpcuop05ZPlFnBpjZtznJf+8
	 PVdOXAqipnQvWNmG6y2vDDelPSjrWMyjHZNql3y2/j1rNtZz0ca7cXM88b4ICjFO8P
	 LcMSxi1vuPC0Jvnx6qr5EqNIDr+LYMLo9gD0p+LkwfDMXvPVnqrv+WlIgi2i8MTWOq
	 GNvOGYC6x2SKA==
Date: Sat, 5 Dec 2026 00:59:38 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Maoyi Xie <maoyixie.tju@gmail.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, Ramona Gradinariu
 <ramona.gradinariu@analog.com>, Antoniu Miclaus
 <antoniu.miclaus@analog.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, linux@analog.com, Sean Nyekjaer
 <sean@geanix.com>
Subject: Re: [PATCH 0/4] iio: check more register fields used as table
 indices
Message-ID: <20261205005938.73cceb05@jic23-hlaptop>
In-Reply-To: <axFEH-scthwv_qJN@ashevche-desk.local>
References: <20261130122853.2473023-1-maoyixie.tju@gmail.com>
	<axFEH-scthwv_qJN@ashevche-desk.local>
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

On Thu, 3 Dec 2026 12:27:43 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Mon, Nov 30, 2026 at 08:28:49PM +0800, Maoyi Xie wrote:
> > As mentioned in the cover letter of the first series [1], a few other
> > IIO drivers have the same pattern. This series adds the same kind of
> > check to three of them.
> > 
> > Patch 2 only changes the return type of two fxls8962af helpers to int.
> > Patch 3 then adds the check to one of them.
> > 
> > [1] https://lore.kernel.org/linux-iio/20261123135554.2983499-1-maoyixie.tju@gmail.com/  
> 
> TBH, it requires precious time to check if the cases have underfilled arrays and checks
> are not fully a dead code, so
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> on the assumption that it theoretically might be used.
> 
For the record and perhaps because sashiko might pick up on it
eventually - these are hardening not fixes because there is no
expectation that the hardware will return reserved values for these
fields.

Applied to the testing branch of iio.git.

Thanks,

Jonathan


