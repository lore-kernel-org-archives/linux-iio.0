Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425770;
	b=5RH8sT8JPtxVn3q1Firhwpy8GodYX/wl/iihyNy5MTsyWDojJuYL5m2mb9MPtCCq00za
	 yscCdfJjwqIaUQtF5aPH5NPP7ZWX2qH5qD+aZIE6UhJlJW1ikCHWE3gWZgPEEFgZ+fEjS
	 UxgUtXmaCpQMB6ZOpyg9z3/yhVX2/iKtxOWzC2TJn6VzfV/e5MUATHb23vDTEZdihhxXw
	 DOkVA72qT6u/W4sPaHKhR1njLnfbAffrdQrv/6JQxJar0ulhpkoqDKUvZWfwZMBizUUfT
	 WS72AgTAVBMtKBNs6EEkDpkKnRT7k5xK5UpHSBkef5xezFT5Ua3OW2W2UfXvMFN7zIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425770;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=57oKGvo6uC0I+sfImosfBSTKF8+MozgwRX9AeD2rvYE=;
	b=R1WpYgMFn4O+zC9scWC/idiDsf/tB+WzOCRa06NprfJU0CqTJJJcyUGl58cXaZmL4/ji
	 d4LBxvjCjiHda2IScZc0CrcCntitDZhh+nQGaHqToYXxybjKNZSOsFEeih3CMmG8p4vjH
	 zDQUkU0M/zHviUDyqtopqz4tD+/Kvg70dEKtrdH2cfZh6Y2u4u172RzaH9A5M/1qWFwmV
	 abYjQbMd70lZ+cruGhUR0jJbulMLpKWu2Om+37kNN8bWJP8TZPlR+hFNRl3L2hKQC5l2J
	 CEJHRSSh3wWco0M+6BlsbUm+cbVlL05Ml98/fuuF0ndr6o+NYnoXSclKnH6E6TDD8Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dx4stFPr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B496606A322;
	Fri,  4 Dec 2026 23:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dx4stFPr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7319B1F00936;
	Fri,  4 Dec 2026 23:09:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796425770;
	bh=57oKGvo6uC0I+sfImosfBSTKF8+MozgwRX9AeD2rvYE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=dx4stFPr1krkZ5NaGz4/X444lTXx47O7ZEutz1LioYMJu/lJCE9flauwRqPTilQf0
	 I7R6IJhZH4IRXw9YiVh98dWKYfysVOo6S/3dD9tIBRRdlYuR8icFj6PkZEhsqj0BiS
	 AGQ8k+5ry9A4kJW4Qt0hVZIvmgkDPVES1b2nNdCQL3/Eolneh3oqB1L5JsVGA8qhrz
	 znSG6PX+sLNUHpMJ7ba8HhT0P0+zOcnk9vKddc+bsI8ObY4Oa7mTVuRzsz/FGwJP7q
	 9zjbGNCD6k51AL+4SbmnfxZjNiH4KwFzcVwIS2rmeewdbfbWdVUpV1mFPK0HyrUu6R
	 9F+0ZQH1dcDiw==
Date: Fri, 4 Dec 2026 23:09:25 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Maoyi Xie <maoyixie.tju@gmail.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, Andrea Merello
 <andrea.merello@iit.it>, stable@vger.kernel.org
Subject: Re: [PATCH] iio: imu: bno055: restore the order of the gyroscope
 range codes
Message-ID: <20261204230925.2e506f89@jic23-hlaptop>
In-Reply-To: <20261128193322.7a32cd60@jic23-hlaptop>
References: <20261125082840.1340359-1-maoyixie.tju@gmail.com>
	<awbovcR_uXgM35WE@ashevche-desk.local>
	<20261128193322.7a32cd60@jic23-hlaptop>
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

On Sat, 28 Nov 2026 19:33:22 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> On Wed, 25 Nov 2026 15:55:09 +0200
> Andy Shevchenko <andriy.shevchenko@intel.com> wrote:
> 
> > On Wed, Nov 25, 2026 at 04:28:40PM +0800, Maoyi Xie wrote:  
> > > Commit 399b883ec828 ("iio: imu: bno055: fix OOB access of hw_xlate
> > > array") also reversed the hw_xlate table of the gyroscope scale.
> > > bno055_gyr_scale_vals[] runs from 125 to 2000 dps, which the chip
> > > encodes as 4 to 0 (datasheet, Table 3-9 "Gyroscope configurations").
> > > 
> > > With fusion off, in_anglvel_scale now reports and selects the ranges in
> > > reverse order. Restore the order.    
> >   
> > > Fixes: 399b883ec828 ("iio: imu: bno055: fix OOB access of hw_xlate array")    
> > 
> > I agree with the fix, it's unclear in the culprit commit why the order was
> > reversed.
> > 
> > Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> >   
> 
> I'm letting this sit a while longer in the hope David sees it and
> maybe can provide some background on the original fix. 
I've applied it but for the next merge window rather than the fast route.
That should leave some more time for any surprising feedback

Thanks,

Jonathan

> 
> Jonathan
> 

