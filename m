Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798725989;
	b=0Ztbb+tYJf0ktETjQggEUYuZuOFTWbSbvY9OySMniPJmPWPEW68B4CmRs0KVD8RBin2v
	 gtgVPI1Peh8e2mSsRAHNLH7BvHYwL38Hln3Q3S9YkkM+6afJ5V4HRQERSmO2OcRGa0Oj3
	 S+JK6kZazr5ulY1ijtaUuSsEDh/o0viJ3iw4AvwP4UJMnqZNAqsvU1f/ZiRzPVqEmjT9E
	 um2jaQIPgXu3eqaA/EiRyo+yLsPe4xTvuyazVrNcxh1gkDQGytfGhdYzXU4vrW9n9/ft1
	 cmDM4KieO0Zg9haKAsgMBmPK0+gzsjC/mVv4xDuil0uKZmudKZwsZyW+AZ71NRJfAIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798725989;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Message-Id:References:In-Reply-To:Subject:Cc:To:From:
	 Date;
	bh=r1yKn497AnpAC5GrrL/s4PM8Vm1pfxRY8vgDjZh2hyI=;
	b=lf+GWcucc1c7fA/eb7jlH2cZ5A1vZvcgEvbzp04kDvILCCFGYLu5MPwoK6GbeGhZSOi6
	 dIbU1/Nchvt3aaYq3odi91CcSmEpts8+j86Jb1/2C37Pk6PlnYTLc1ZT32DrlT/wjhi1G
	 4CdC34iBjCpIQQd8zSTAVHfwTzp1rBhcJUYmYJQOQltyb62e+yYEQAxpuxc7GCEjF5Y5L
	 yhC3OcpYi34f//7Zq71XJPz8b9ZUSr1AeQVLk8VeEa28GVEF6lFg/2IqRFL0FrEZXaq8b
	 kXEo126PNTAcbOECVkXxsF3SSm+fyZjuJpdnvgpVxlNwVLFvExAl3JJdv6Al29F1XAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L9YwE11H;
	arc=none smtp.remote-ip=95.215.58.66
Received: from out-66.mta1.migadu.com (out-66.mta1.migadu.com [95.215.58.66])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7C09606A31F
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 14:06:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7C09606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L9YwE11H
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=uiN3ndVxyQHgqJZ6BKi4dSB6d4bOVn6LrISaRnS5v04=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798725987; v=1; x=1799330787;
 b=L9YwE11HBXFPMhOCfN/lHTaSf8JxXjcZeUhcX2z1kyrbzmdaCYLT1YYSPvH4szfsmpkMF+2y
 RPYVS4Lzdzm6M7AB4KiqVrk3jexg6/aeGPQtDHY+yMsDNSTEE+AWkwEY7qJLtzXbMERr94c/ZJE
 WXbusWrTKtT6fVY+19i71NBg=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3cf9a7d80415ff9f;
	Thu, 31 Dec 2026 14:06:26 +0000
X-Mizu-Trace-ID: 3cf9a7d80415ff9f
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=utf-8
Message-Id: <DNYZ5ARZZQ2P.3Q6ILMFKQSPL@alps1.migadu.com>
References: <20261230153754.5931ea65@jic23-hlaptop>
In-Reply-To: <20261230153754.5931ea65@jic23-hlaptop>
Subject: Re: [PATCH RFC 0/4] iio: add mount matrix helpers to core
Cc: "He Xin" <hexin@hexin.host>, "Andy Shevchenko"
 <andriy.shevchenko@intel.com>, "David Lechner" <dlechner@baylibre.com>,
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, "Andy Shevchenko"
 <andy@kernel.org>, <linux-iio@vger.kernel.org>
To: "Jonathan Cameron" <jic23@kernel.org>
From: "Sirat" <siratul.islam@linux.dev>
Date: Thu, 31 Dec 2026 14:06:26 +0000



On 12/30/2026 09:37 PM, Jonathan Cameron wrote:
...
> > >=20
> > > iio-mux and iio-rescale copy the source channel's ext_info array.
> > > If we use a flag, could the core populate an ext_info entry at
> > > registration and preserve the driver's sharing mode? In my prototype,
> > > keeping IIO_MOUNT_MATRIX() with a common getter preserved both sysfs
> > > and consumer reads for all four sharing modes. =20
> > We can keep some predefined ext_info tables in the core and fill ext_in=
fo entry at
> > registration. But many drivers define iio_chan_spec arrays as const so =
I'm not sure how we can=20
> > modify it inside the core. I'm also not yet sure if the added complexit=
y for this would be worth it.
> > I'd need some opinion on this. Otherwise the flag approach sound the si=
mplest to me.
> > Something like
> >=20
> > .has_mount_matrix =3D 1, .mount_matrix_shared_by =3D IIO_SHARED_BY_*
>=20
> One option that leaves things less flexible would be to just decide that
> for all new drivers that mount_matrix is device side.  At that point it
> isn't a channel specific thing and we can treat it like some of the other
> core generated attributes name / label etc.  Create it automatically if
> any mount matrix was stored before iio_device_register().
>=20
> Shared by dir is easy to handle. Do we have many more specific ones?
> Seems there are some.  So, how about
I ran grep and foud 9 IIO_SHARED_BY_TYPE and 0 SEPARATE so omitting it soun=
ds sound.
>=20
> iio_register_mount_matrix_from_fw(struct device *dev, struct iio_dev *ind=
io_dev,
> 				  char *acpi_method, enum iio_shared_by,
> 				  bool output, enum iio_chan_type)
> (let's rule out separate!)
>=20
> and stash the information to build the attribute in the iio_dev_opaque?
>=20
> Then generate it directly.  Add a note that for new drivers expectation i=
s
> IIO_SHARED_BY_ALL, perhaps even providing and _ext version with all the p=
roperties
> and a default one with the signature or your original form.
>
Yeah this is simpler. I'll give this a try in v2. Thanks!
...
>=20
>=20

__
Best regards,
Sirat
