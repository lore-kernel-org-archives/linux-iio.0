Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644353;
	b=BB0B562PiKbz1mw+o4rYO78DIB/ImmYFBMNAWpW+G1vAGWUqucCyyN2PAdH+GMp5F9BI
	 /9w7X19HqtESPktYs/rXAJA2uYIy/ANxLIKx+llrepc/ImiSkqHwQPsxtI3iJlQRhrwCP
	 6C0hihirNpY6zjsq4258nl9lT3NZO9iQWnHlekTqGtR4P9ihrrs7jguB1NuGjj/WweW99
	 DsT4+vkIGCLKTg8ML1ATomg5BYgcMx3iYj37tqTykiEmtelirl91iDqYkp5jgXJZ56N4s
	 Ez93PoxzMu1R9A4x9t67MmgBfE6Gb7vuvI6NFvosKb4kYmk6H1zT1r2mlLTTEJEV+mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644353;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NFco5xQ+8ya2uVVdGQ9f+m4WsQJQHF9FwiNnxXbSUmA=;
	b=mHYlzbYMv9MFprlhebi3nfT1g2pyZatSPo176qphhjQ85jIHj+JPNFMKFt/t+DrIlya1
	 PkhBSQjbSK098mFOt/8OC6vxFSDCNDY8T15GcWuKxb17+KU63YHIoX/ZckSHYsUkvgTOA
	 A0eC7ZHEqiy3kvoQhcfvMM+6teTQ7dhQJ62E5mdxnVEA0hEmmz+hel/4VbfpT0Y3taV2+
	 nR+EwvGHxfTKnWm02KMRzyRA5q2EhcynmyBkAbkvTIAE71NZ89BMv6yJasLDPsZQvkkEx
	 cvjBDt4uqpuiULP0ZEZ8dfMHVGmTT+MrKVuwB6o+Cpa7ZeG1yoeQq4xAgtJ2X+YxSuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lTHqqpS/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 090E5606A686
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 15:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lTHqqpS/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39F581F000DA;
	Wed, 30 Dec 2026 15:25:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644352;
	bh=NFco5xQ+8ya2uVVdGQ9f+m4WsQJQHF9FwiNnxXbSUmA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=lTHqqpS/6dulkkmwVrE9AeTz42quFf4HhjzJOqrbFe58bl/ut3x4bZVwQUX88K7MF
	 YLroCv3vjfxGjn/XLCDkiAflNAfdj3spj2pseVONPdBvwV2cyzJAq0e/F9FMaz+Ehv
	 Ra/2EzCHqsyc71fYvxZ6AoWEkbuTWnJNtPWTjpzlpo40J+hm49EV2mNZCsto4mgXVL
	 arhuAOv7R6ZDtmrshTSUSQPEm09Qj2AamigbnAJjunZ6j39LCyfmAVo+KLma3Tn48B
	 w+bp3RRn54Nm3ILNfeLkqyCrcDsvYUZCZMqnXpvseHTtz87y9NGFTkD1rnn12Ml/uI
	 FnEFzMV1CrbLQ==
Date: Wed, 30 Dec 2026 15:25:45 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: "Siratul Islam" <siratul.islam@linux.dev>
Cc: "Andy Shevchenko" <andriy.shevchenko@intel.com>, "David Lechner"
 <dlechner@baylibre.com>, "Nuno =?UTF-8?B?U8Oh?=" <nuno.sa@analog.com>,
 "Andy Shevchenko" <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH RFC 1/4] iio: core: add mount matrix helpers
Message-ID: <20261230152545.0d8982e8@jic23-hlaptop>
In-Reply-To: <fcdd97cb346ddea9a6b51652251b9ece8dd2b735@linux.dev>
References: <20261216-rfc-iio-core-mount-matrix-v1-0-6401b319bd8e@linux.dev>
	<20261216-rfc-iio-core-mount-matrix-v1-1-6401b319bd8e@linux.dev>
	<ayHoe5XV6sFd3xJq@ashevche-desk.local>
	<99e329561fadcb965fa99b200a592ff54d3ef279@linux.dev>
	<ayLW0xAOm4nqRHwI@ashevche-desk.local>
	<fcdd97cb346ddea9a6b51652251b9ece8dd2b735@linux.dev>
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

On Wed, 16 Dec 2026 21:00:40 +0000
"Siratul Islam" <siratul.islam@linux.dev> wrote:

> December 17, 2026 at 12:22 AM, "Andy Shevchenko" <andriy.shevchenko@intel.com> wrote:
> 
> 
> > 
> > On Wed, Dec 16, 2026 at 04:41:11PM +0000, Siratul Islam wrote:
> >   
> > > 
> > > December 16, 2026 at 7:25 AM, "Andy Shevchenko" <andriy.shevchenko@intel.com> wrote:
> > >   
> > ...
> >   
> > >   
> > > > +EXPORT_SYMBOL_GPL(iio_register_mount_matrix_from_fw);
> > >  >   
> > >  Is it namespaced? Perhaps it should, if not.
> > >  It's not. The other mount matrix helper functions around it are not
> > >  namespaced either. Should it(or them) be namespaced?
> > >   
> > Yes, please. We are slowly moving towards namespaced exports as many APIs in
> > IIO already follow.  
> I'm a litte unsure about what namespace to use here. industrialio-backend uses "IIO_BACKEND",
> industrialio-gts-helper uses "IIO_GTS_HELPER", similarly "IIO_DMA_BUFFER", "IIO_DMAENGINE_BUFFER" 
> etc as their filename suggests. But industrialio-core has no namespace export currently so not sure
> which one to use. There's a "IIO_DRIVER" export from the industrialio-adc file. But this file sits with
> adc drivers. So maybe "EXPORT_SYMBOL_NS_GPL(..., "IIO_MOUNT_MATRIX")"? (Optionally, move all the mount matrix 
> logic to a new file industrialio-mount-matrix.c?)

At some point we'll probably end up with a top level IIO namespace.
I think we can introduce that now and put this in it.  Not a particularly high
priority to move the other registration functions over.

Jonathan

> > 
> > -- 
> > With Best Regards,
> > Andy Shevchenko
> >  

