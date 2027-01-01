Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798819697;
	b=f6kyeCTVfpuTQ0C/z5DttkXe5aOC5s3Z+T8gNZ8/R2H7XdBhIH6tg0L53rrNQWc+1YCm
	 IVGiUR7wa5hU4ovzBxjYW4q7BQuUn8zFNDpENm8NUxE6Gg5b9R6DbZZsFTMDvcw0b1oYZ
	 JMQr6TQBGY7H8J+i7IpGhJGiGFAdVS+Ui0Uge+5Uiq1GQTRT6USgu1+mJzfVpGoicd4k0
	 FQUnJiQk8Hao3YUTZq0Rwtx3e1qxpiDm7kzmiiLgIjpKC+V0M/z8M+MxL/jqL1jfvD1/F
	 V2Q5I3xbqtdyoou6jyjyzhVljgJaO9XmoBazyDMkjAXixL4rM8vDuofwZnPWHu37q7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798819697;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iAxT/FuzO6DYDW8vKpLDssRYTaSdbOLs5jDBsLw8D2k=;
	b=djlkc2E6QqWxlndFIHlE0omPH7ToeOpQZlgqX8Mkq50ZsfFu1M7BHe95u0Qxa4We6EX7
	 YlYwDZAmG7PrMzDlbFNZSDdW/U9W/AMGus5pOCTYLWbsT7Mhb1KqmOcsIK96GkaHdppbX
	 fF1nX/Qj2iYxivWfFg3wXw3bqqZ5SI0wKRM5Amcvf72vBs5EY+vsY1Gncnq0ky4/u4If3
	 2rgxLGgw424pOCq3kxVUeBcWKY7Q40v+Fak1TLvyNniQ/Mz5tJpXZWGqZyX0aPBZvj4fI
	 MuccwWOWHDYTEPXD6/S9X8xPWR6qwW3EtNvqlR+f03wug0Zj120UgxKMbWdCGB8u2Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iM0pjeKT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D37B7606A31F
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 16:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iM0pjeKT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B958B1F000C4;
	Fri,  1 Jan 2027 16:08:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798819697;
	bh=iAxT/FuzO6DYDW8vKpLDssRYTaSdbOLs5jDBsLw8D2k=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=iM0pjeKTe10e7q0bRBWie51ptRaRZS4RihHbv20UUD4peKS/qzGp8HS/Hs2NTobkZ
	 3kkxfr92tI/rbM6LIDdteDcm1sX9x1QzJDpanM+inGnStr6E0raacdcy22pru6l12A
	 XavTfGTi0d7BC58YnbzfC/ZhHfq5lY5M0a8OQ1gE4LBS++qwjAABfknlyEj/ok3g/J
	 w9MyE9JHMSCTpuvAVqSYtYBtJGoKO0JpyHMGd6e/tniscOHmawwCvixcYD5oSPgJue
	 7DnzVlDyirNDFdN0Hwfye4AClEcCyAw/ZPQWfFduUg1i41RO/K7rS+SFd50qMPIINI
	 NjuShilDauxPA==
Date: Fri, 1 Jan 2027 16:08:09 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Siratul Islam <siratul.islam@linux.dev>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, hexin@hexin.host, Andy Shevchenko
 <andriy.shevchenko@intel.com>
Subject: Re: [PATCH RFC v2 1/4] iio: core: add mount matrix helpers
Message-ID: <20270101160809.51072a6c@jic23-hlaptop>
In-Reply-To: <20270101-rfc-iio-core-mount-matrix-v2-1-64ac5debb4b0@linux.dev>
References: <20270101-rfc-iio-core-mount-matrix-v2-0-64ac5debb4b0@linux.dev>
	<20270101-rfc-iio-core-mount-matrix-v2-1-64ac5debb4b0@linux.dev>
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

On Fri, 01 Jan 2027 04:22:20 +0600
Siratul Islam <siratul.islam@linux.dev> wrote:

> - Add helpers to core for mount matrix registration
>   so that drivers don't have to reinvent the same process everytime.
> - Add struct iio_mount_matrix_info* to iio_dev_opaque and allocate it for
>   the drivers internally, only when needed. This struct contains the
>   mount matrix and other information passed by the registration helpers.
> - Generate sysfs attributes automatically based on
>   iio_mount_matrix_info
> 
> Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> Suggested-by: Jonathan Cameron <jic23@kernel.org>
> Signed-off-by: Siratul Islam <siratul.islam@linux.dev>

Sashiko's first comment seems like a good idea to me.
https://sashiko.dev/#/patchset/20270101-rfc-iio-core-mount-matrix-v2-0-64ac5debb4b0%40linux.dev

Not the second one though as we asked you to put this in a new namespace.

A few comments inline.  Whilst what I suggest is rather wasteful it isn't
a fast path and I think it is good to keep this working the same way as
other channel attributes (the ones from various info_mask bitmaps).

Jonathan


> ---
>  drivers/iio/industrialio-core.c | 150 ++++++++++++++++++++++++++++++++++++++--
>  include/linux/iio/iio-opaque.h  |   2 +
>  include/linux/iio/iio.h         |   5 ++
>  3 files changed, 153 insertions(+), 4 deletions(-)

>  
> +/**
> + * iio_register_mount_matrix_from_fw_ext() - register firmware provided mount matrix
> + *
> + * @dev:		device the mounting matrix is read from
> + * @indio_dev:		IIO device to associate the mount matrix with
> + * @acpi_method:	(Optional) ACPI method name
> + * @shared_by:		IIO_SHARED_BY_ALL, IIO_SHARED_BY_DIR or IIO_SHARED_BY_TYPE
> + * @output:		output if true, input channels otherwise
> + * @type:		channel type for IIO_SHARED_BY_TYPE
> + *
> + * Use this when configurability provided by iio_register_mount_matrix_from_fw
> + * is not enough, or IIO_SHARED_BY_ALL is not desired.
> + *
> + * Returns: 0 if success, or a negative error code on failure.
> + */
> +int iio_register_mount_matrix_from_fw_ext(struct device *dev, struct iio_dev *indio_dev,
> +					  char *acpi_method, enum iio_shared_by shared_by,
> +					  bool output, enum iio_chan_type type)
> +{
> +	struct iio_dev_opaque *dev_opaque = to_iio_dev_opaque(indio_dev);
> +	struct iio_mount_matrix_info *matrix_info;
> +	int ret;
> +
> +	if (dev_opaque->mount_matrix_info)
> +		return -EEXIST;
> +
> +	if (shared_by != IIO_SHARED_BY_ALL && shared_by != IIO_SHARED_BY_DIR &&
> +	    shared_by != IIO_SHARED_BY_TYPE)
> +		return -EINVAL;
> +
> +	matrix_info = kzalloc_obj(*matrix_info);

Use some __free() magic.

> +	if (!matrix_info)
> +		return -ENOMEM;
> +
> +	if (!iio_read_acpi_mount_matrix(dev, &matrix_info->matrix, acpi_method)) {
> +		ret = iio_read_mount_matrix(dev, &matrix_info->matrix);
> +		if (ret) {
> +			kfree(matrix_info);
With __free this goes away.
> +			return ret;
> +		}
> +	}
> +
> +	matrix_info->output = output;
> +	matrix_info->shared_by = shared_by;
> +	matrix_info->type = type;
> +
> +	dev_opaque->mount_matrix_info = matrix_info;

	dev_opaque->mount_matrix_info = no_free_ptr(matrix_info);

Will then hand over the ownership.

> +
> +	return 0;
> +}
> +EXPORT_SYMBOL_NS_GPL(iio_register_mount_matrix_from_fw_ext, "IIO");

>  static const char * const clock_names[] = {
>  	[CLOCK_REALTIME]	 	= "realtime",
>  	[CLOCK_MONOTONIC]	 	= "monotonic",
> @@ -1541,9 +1638,30 @@ int iio_device_register_sysfs_group(struct iio_dev *indio_dev,
>  
>  static DEVICE_ATTR_RW(current_timestamp_clock);
>  
> +static bool iio_mount_matrix_matches_channel(const struct iio_mount_matrix_info *matrix,
> +					     const struct iio_chan_spec *chan)
> +{
> +	if (chan->channel < 0)
> +		return false;
> +
> +	if (chan->output != matrix->output)
> +		return false;
> +
> +	switch (matrix->shared_by) {
> +	case IIO_SHARED_BY_DIR:
> +		return true;
> +	case IIO_SHARED_BY_TYPE:
> +		return chan->type == matrix->type;

with below this would need to let through shared by all as well.

> +	default:
> +		return false;
> +	}
> +}
> +
>  static int iio_device_register_sysfs(struct iio_dev *indio_dev)
>  {
>  	struct iio_dev_opaque *iio_dev_opaque = to_iio_dev_opaque(indio_dev);
> +	const struct iio_mount_matrix_info *matrix = iio_dev_opaque->mount_matrix_info;
> +	const struct iio_chan_spec *matrix_chan = NULL;
>  	int i, ret = 0, attrcount, attrn, attrcount_orig = 0;
>  	struct iio_chan_attr *p;
>  	struct attribute **attr, *clk = NULL;
> @@ -1567,12 +1685,30 @@ static int iio_device_register_sysfs(struct iio_dev *indio_dev)
>  			if (chan->type == IIO_TIMESTAMP)
>  				clk = &dev_attr_current_timestamp_clock.attr;
>  
> +			if (matrix && !matrix_chan &&
> +			    iio_mount_matrix_matches_channel(matrix, chan))
> +				matrix_chan = chan;

I'd treat this the same as other channel attributes. Call 
				ret = iio_device_add_chan_devattr(indio_dev,
								  "mount_matrix,
								  chan,
								  mount_matrix_show,
								  NULL, 0, matrix->shared_by);
				if ((ret == -EBUSY) && (shared_by != IIO_SEPARATE))
					ret = 0;
				if (ret)
					goto error_clear_attrs;

				attr_count++;

here and let iio_device_add_chan_devattr() take out the duplicate attributes for us.

Also drop the special case for shared_by_all. This will happily generate that
one as well.

Obviously this isn't that efficient but the advantage is this attribute works just
like the ones coming from info_mask. 


> +
>  			ret = iio_device_add_channel_sysfs(indio_dev, chan);
>  			if (ret < 0)
>  				goto error_clear_attrs;
>  			attrcount += ret;
>  		}
>  
> +	if (matrix && matrix->shared_by != IIO_SHARED_BY_ALL) {
> +		if (!matrix_chan) {
> +			ret = -EINVAL;
> +			goto error_clear_attrs;
> +		}
> +
> +		ret = iio_device_add_chan_devattr(indio_dev, "mount_matrix",
> +						  matrix_chan, mount_matrix_show,
> +						  NULL, 0,
> +						  matrix->shared_by);
> +		if (ret)
> +			goto error_clear_attrs;
> +	}
> +
>  	if (iio_dev_opaque->event_interface)
>  		clk = &dev_attr_current_timestamp_clock.attr;
>  

