Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431725;
	b=GOdVPCaz9xwlgY5zBVy61lBbEAM2R6zFOkNhcS73KlCXJ5janWyzjNFDMnKvIx0Z0A/Y
	 ujqAI2mdTYsAW712Q84V5tUo1+spmvoew7sMEPMpVTzLW03eY2scEZWSWt0ztXj+KaYVi
	 OL4yzqSKzoYEzf0td2zbN1o4PDHzZdmH3c6eva51aLs4x7J+60b+o/l0RqcsD9H46EwsK
	 +22lHS9b5c0GzrD3jrIgQ8EeCk+xGbudqDj5HqJDPkoeBjYlvgJC7PPn/7ZydACsVswne
	 CpFJ8shgcxUwNik7eVS22mzGHZ7CFnXQaYw5eiMBh3M+pHseJv7xhrBm3r7QNKHn5Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431725;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XJTRb2xTRSZVoNFCRu4YKXV7noCR6lEoK9IsnYcEKTE=;
	b=f1hPfPFxMXzTPIJCDKJEK2J7mbJAd7VxooEgeJbdGI4LFT5RR1NH+gSD1SKNniJ1J3PI
	 Aq7V8Z6RnnEGYOiB/9f4ma6bU6KJ0MNDtcOe3VcAlFCc5DD1ifsiE0g/KLh3ps/nMi8c/
	 wr658enuyf72J3MOh1tEGgiCtDawzIkcoHhp0Vmoj6516Tqfl8s0uNbwHlEphSXFWwVhV
	 RepRTD/DQua5Uh56CEpULBEfT6yPNe89U64W/seCVbhzx36+YxVIuv4rONDCWVvK1yh/O
	 BWJQDt/gRUO0j7XD3PDtGuifO9E9hpzorg6s1qB4ndvsI/3XYdrg6oRZeJlATUD6nwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DPoOyuWM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 119F5606A32C
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 00:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DPoOyuWM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E65541F00A06;
	Sat,  5 Dec 2026 00:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796431724;
	bh=XJTRb2xTRSZVoNFCRu4YKXV7noCR6lEoK9IsnYcEKTE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=DPoOyuWMAfseAC9t0feSijvLQKh01zEbOXZR8K9ZDNsnJzQCMBHNhqaHBYok+uuuV
	 gfTQPXlTm8dfosPKSXtvE5arlzOxX6FkH74gQR0Ewajssx2VmgR1bS6YugGn8MANT9
	 VFLKh3hXDqmuQfqgWHKW1FFgv046T1uCecM1p76Wa7rnzEVpAcHdGYYSwBGb3CWsLH
	 Yf4RNDlfjSbxdVJDXoq8lHCYLFRFz8wIuxOsk9PnbOUhvVXGaIDMCw+nS8RR1BHZeh
	 VipHYAZVJDH97NUoZe6qU+PhJGSVceQ/29jgzUinP8pSWrqyu+RSGN6t/p8+/WNo91
	 Br7W07k8KG3vw==
Date: Sat, 5 Dec 2026 00:48:36 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: hexin@hexin.host, linux-iio@vger.kernel.org, Michael Hennerich
 <Michael.Hennerich@analog.com>, Puranjay Mohan <puranjay@kernel.org>,
 Marcelo Schmitt <marcelo.schmitt@analog.com>, Antoniu Miclaus
 <antoniu.miclaus@analog.com>, Ramona Gradinariu
 <ramona.gradinariu@analog.com>, Petre Rodan <petre.rodan@subdimension.ro>,
 David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, linux@analog.com
Subject: Re: [PATCH v2 16/18] iio: accel: mxc6255: support mount matrix
Message-ID: <20261205004836.6dc38fa0@jic23-hlaptop>
In-Reply-To: <aw6hoAxd_hoYULZJ@ashevche-desk.local>
References: <20261130-work-v2-0-9eccecc71702@hexin.host>
	<20261130-work-v2-16-9eccecc71702@hexin.host>
	<aw6hoAxd_hoYULZJ@ashevche-desk.local>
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

On Tue, 1 Dec 2026 12:29:52 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Mon, Nov 30, 2026 at 02:29:45PM +0800, He Xin via B4 Relay wrote:
> > 
> > The driver ignores the mount matrix described by the firmware (ACPI
> > _DSD "mount-matrix" or the devicetree property), so the orientation
> > reported to userspace is wrong whenever the sensor is not mounted
> > axis-aligned with the display.
> > 
> > Read the mount matrix at probe time and expose it through
> > IIO_MOUNT_MATRIX(), as several other accelerometer drivers already do.  
> 
> ...
> 
> >  struct mxc6255_data {
> >  	struct i2c_client *client;
> >  	struct regmap *regmap;
> > +	struct iio_mount_matrix orientation;  
> 
> Looking at number of patches doing the same, the proper location for this most
> likely is IIO opaque structure with the parser filling it and IIO core handle
> without exposing to each user that needs it.
> 
> TL;DR: I don't like the idea of duplication.
> Jonathan, what's your view on this?
> 

I'd like to see what that looks like.  I replied to another thread
on this earlier. If we think the ACPI interfaces are reliable enough
and can pull those in as well, 'maybe'.  One big complexity is the
'shared_by' that varies a lot across drivers. Perhaps more than it
needs to. Given that the ABI usage is probably correct (if inconsistent)
for all the options we need a way to carry that over to any core helper
and we need a way to tell it what device to look at for the firmware.

So it might end up being something like

iio_register_mount_matrix_from_fw(struct device *dev, struct iio_dev *indio_dev);
that would grab the mount matrix, stash it in iio_opaque.

Then a magic bit in iio_info_mask_* that is handled different from the others
so that we keep the channel association and 'shared_by' that ext_info is giving us.
You'd need to add something in iio_device_add_info_mask_type() I think.

Hence I'm not sure this won't end up uglier than the current repetition with
the heavy lifting already being done by core helpers, the drivers are just
stitching that together.

So it's one of those 'show me the code' situations.  If anyone is
looking at this, base it on my testing tree as Rodrigo just rewrote
how we handle the attributes (I picked that up earlier today)

Thanks,

Jonathan

> >  };  
> 

