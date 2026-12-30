Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645082;
	b=CT5Jtnv2PalyJf/fH1Js1nxqd37KRmwYti8+KRBMJ8qfQ3twlCXipfDC8ON9DlMaw0zw
	 0E+j4SNGnJ8ZMPob1rGLL/ymiF1ejlGwXnhWNXD9Psd4lC/A72tfchnQ2o+cXxWyqG0bL
	 HBJP60SGmr3XdMeVaqDINAFSmr2Pqot6axP3XTEqZOYITiU9U9xXORLydgDBLtyygOTwq
	 hjL5NLNracsPpED0Q0UddQAuolPQxI7EaJUcwwc3zGDqBC0j6NT0JyBXV25nUJ2s66K7K
	 85EoY8l5v2fpdLWBfxz5EWJqLBvo3X/sui6n5Uv+IfP1MXYSTB4mIrY9TVyAFKkisrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645082;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sV/x8QHi6iTBY/aW2Ey0GnWT3tXr8Oilzm1M7LIjPhg=;
	b=SGHwdxaHez2s+WgXClEwLuyQad2UVjbOlZ2pSftViMSHN1psUc4j6hTcArQZTeY+QyVO
	 tMromoMYUAkHzJFrdnv4KQRUplSHREbNBAKNY8GADBGlbmQGHPrVCYoA5WdtudNypWztd
	 jKFcXagVjRClWv1JN92C6tnq8qM6hqWpnCEVSKBu/N0xUkAdHvbI+AJ40t0TyqdmtzVTe
	 4qMOgBD08Rf3YBqh0xRBlkWHhdYTnkdi6MCASsppztNDwc0PxgGjXmNAeFlBj/lfGlU4Z
	 Z4NlK5/rVcLmgCMDhLzgPuboFyNNNfnb36jha+EW6Vdn5FfxYRb5hIoaFgFQhsYI1lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=acRrMxOB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4044606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 15:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=acRrMxOB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AB041F000D9;
	Wed, 30 Dec 2026 15:37:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645082;
	bh=sV/x8QHi6iTBY/aW2Ey0GnWT3tXr8Oilzm1M7LIjPhg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=acRrMxOBI0OpX7cVjMyKtS9IXFXSiG4Kv8QvlgS2nL+R9yE5qq/Ebny3kQVtcsLhs
	 NAVYGkFeNmhZGOaMxdUlODpB6kPNg58iiEwjhCCT/w0qECmJYqff7Ru2H1yfSVem3u
	 SyxAPZz3G74WZj3D82Ne/JRobv51REZXN2BaFcqsw9L66PkPT1M+5ULwO1woP2N7zc
	 k08MuzCBWFP/O5WZ5/UTGRQlGeBUkCnxI4nvyljdqyP+TOe+FH9T3P6peWqPdOekxY
	 g36d/V6vJdx8BMTU5cBgv3lFng8N+GQJCFy0dqb3abAHREs+bKprH9ltVzq5VmKN1e
	 2j7lBEGdxcyUA==
Date: Wed, 30 Dec 2026 15:37:54 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: "Siratul Islam" <siratul.islam@linux.dev>
Cc: "He Xin" <hexin@hexin.host>, "Andy Shevchenko"
 <andriy.shevchenko@intel.com>, "David Lechner" <dlechner@baylibre.com>,
 "Nuno =?UTF-8?B?U8Oh?=" <nuno.sa@analog.com>, "Andy Shevchenko"
 <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH RFC 0/4] iio: add mount matrix helpers to core
Message-ID: <20261230153754.5931ea65@jic23-hlaptop>
In-Reply-To: <7b83a19a0b5d403c413df47e2f1b2e2398e9650c@linux.dev>
References: <20261216-rfc-iio-core-mount-matrix-v1-0-6401b319bd8e@linux.dev>
	<ayHptuaj_4fey7r-@ashevche-desk.local>
	<921f1dee-0575-431b-abb3-72ba271870c5@hexin.host>
	<7b83a19a0b5d403c413df47e2f1b2e2398e9650c@linux.dev>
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

On Wed, 16 Dec 2026 16:17:42 +0000
"Siratul Islam" <siratul.islam@linux.dev> wrote:

> December 16, 2026 at 5:19 PM, "He Xin" <hexin@hexin.host> wrote:
> 
> 
> > 
> > Hi Andy, Siratul,
> >   
> > > 
> > > Yes, this is almost good. We need to think how to get rid of that
> > >  ext_info (or minimise it to some boolean flag) to get better approach.
> > >   
> > In a separate QEMU prototype I tried a channel flag and had the core
> > create just the sysfs attribute. On a synthetic device the name, mode
> > and contents of in_accel_mount_matrix were unchanged, but
> > iio_read_channel_ext_info(chan, "mount_matrix", buf) returned
> > -EINVAL instead of 28 bytes.  
> We want to move "mount_matrix" out of ext_info so I think this is expected.
> Do we need to preserve this very specific behavior of calling this function with 
> these exact arguments ("mount_matrix")?. iio_read_channel_ext_info
> still behaves the same. We are not breaking userspace, 
> as far as I can tell (or are we?)
> > 
> > iio-mux and iio-rescale copy the source channel's ext_info array.
> > If we use a flag, could the core populate an ext_info entry at
> > registration and preserve the driver's sharing mode? In my prototype,
> > keeping IIO_MOUNT_MATRIX() with a common getter preserved both sysfs
> > and consumer reads for all four sharing modes.  
> We can keep some predefined ext_info tables in the core and fill ext_info entry at
> registration. But many drivers define iio_chan_spec arrays as const so I'm not sure how we can 
> modify it inside the core. I'm also not yet sure if the added complexity for this would be worth it.
> I'd need some opinion on this. Otherwise the flag approach sound the simplest to me.
> Something like
> 
> .has_mount_matrix = 1, .mount_matrix_shared_by = IIO_SHARED_BY_*

One option that leaves things less flexible would be to just decide that
for all new drivers that mount_matrix is device side.  At that point it
isn't a channel specific thing and we can treat it like some of the other
core generated attributes name / label etc.  Create it automatically if
any mount matrix was stored before iio_device_register().

Shared by dir is easy to handle. Do we have many more specific ones?
Seems there are some.  So, how about

iio_register_mount_matrix_from_fw(struct device *dev, struct iio_dev *indio_dev,
				  char *acpi_method, enum iio_shared_by,
				  bool output, enum iio_chan_type)
(let's rule out separate!)

and stash the information to build the attribute in the iio_dev_opaque?

Then generate it directly.  Add a note that for new drivers expectation is
IIO_SHARED_BY_ALL, perhaps even providing and _ext version with all the properties
and a default one with the signature or your original form.

> 
> > 
> > One case for a separate firmware reader [1] is st_lsm6dsx. It reads
> > one matrix per chip before registering several IIO devices. Would it
> > make sense to factor the lookup out of the registration helper so
> > that driver can keep a single firmware read and its shared storage?  
> Nice find! It depends on how many drivers use this and if it's really worth the additional 
> complexity. I'm not sure we really need to cover every possible case. 
> We are adding helpers to minimize duplications that most drivers end up with.
> A few drivers with complex requirements can still use the old way. But I think 
> we need more opinions on this.

I'd leave the fiddly cases alone at least for now.

> > 
> > [1] https://lore.kernel.org/r/axfCttxe1PJyTLWr@ashevche-desk.local/
> > 
> > Thanks,
> > He Xin
> >  
> 

