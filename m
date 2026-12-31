Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739942;
	b=RVhiGNPEDi4rk3zhd64nTn5ZpKIiGanI6ECuvZVNYu8XiEzkw16Z5qEJrie5dKsoBZPt
	 tslIOTxUY4EyOU3QOO+drGFNHhhb0XRqxWwmiz6V9NxMCG3iVak1OlrWCl772txshXbnb
	 FlZ0R2fPlw5uRYCF+DzJUmD3JGLhCz/fR1ZAdDjqRBB5cO4AkiXyXGVo6v7at8BgIJaC7
	 Krln4q8Lj+U3GibwgurGv15S8w8zjugpoPCcmWpS3kDTiVxWaGl1SPNGDXmGMKwuVLWOc
	 ukfMJFeFnx+RWDvPF7R84SrH7ulmSHPpcqLkcDoycwhZhe+esGcqlKLGNApyrfuHaog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739942;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7vbASZyaYPwfmnCJiRcIWtjfpoPFaiSzB2UDCe5bve8=;
	b=hG5DH/mLD9NO2sy0F5SvmmNMfknRCK2bLaRx3vS83/FLt0qKDnoS+qYRZ+unoT30hZpI
	 1klgsSIFRjwEScfjo3goXX4TPqj75GPxeYC0pBENy/R5xlDeHuF1He6WG+BtB+fR3DU+C
	 eeimYrwEA2pJUC9K3YQJFlk1FXqEP8FkAdiCKy6MuzJwwx34iHJARvBpy0dUQ4Ds9igba
	 y3JW6rbWU4JXdRJIn3zcj3EihTb9ked+fVBlwqs0BP9Gp0pYtv1g9mzWPWVMqzp+8Di9T
	 LxxOJanWykrNMntMEjqfAZ89oida8vzIvn477WlAp8LsKQEPqRHAR2ttfBfKTPfOasA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QVH/SEkt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13746606A31F;
	Thu, 31 Dec 2026 17:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QVH/SEkt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E6921F000C4;
	Thu, 31 Dec 2026 17:58:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798739941;
	bh=7vbASZyaYPwfmnCJiRcIWtjfpoPFaiSzB2UDCe5bve8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=QVH/SEkt91nH8BW6+2ubzSuvKzXadatGwGVNuEvofDsW7V/NR23zn0s+M7EpFco18
	 nOgPCILGMD10+KdJbQw4K45ejVBAzDKyDUY3qjTid/B3kAl9gvucG2K2y73phP2irI
	 JJ8bQrRJZ+hT8sqHNMojerIT6KZ51v/rNi52H7abmL4tEeB0SETSb7wqukbBvTZIC1
	 3eDsoA/UFKp57p+uZi63T/GDtiA6hfzyCR+nr2T56zxWSJevcNz6IWskwR/tgXD06K
	 pQfOzGPGgPatCrNxdhYrJHF5mywveAX4F4IZLqBe1xNsdYuzWj544DWqScVa15tmgK
	 NF9F1/omFWStw==
Date: Thu, 31 Dec 2026 17:58:51 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Marcelo Schmitt <marcelo.schmitt@analog.com>
Cc: <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux@analog.com>,
 <Michael.Hennerich@analog.com>, <nuno.sa@analog.com>,
 <eblanc@baylibre.com>, <dlechner@baylibre.com>, <andy@kernel.org>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <olivier.moysan@foss.st.com>, <marcelo.schmitt1@gmail.com>
Subject: Re: [PATCH v4 1/5] iio: backend: Add calibration source interface
Message-ID: <20261231175851.587f50c2@jic23-hlaptop>
In-Reply-To: <c4c04ecb7ff46754a5265b0f74dc2b72ac363cd3.1798572990.git.marcelo.schmitt@analog.com>
References: <cover.1798572990.git.marcelo.schmitt@analog.com>
	<c4c04ecb7ff46754a5265b0f74dc2b72ac363cd3.1798572990.git.marcelo.schmitt@analog.com>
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

On Tue, 29 Dec 2026 16:43:20 -0300
Marcelo Schmitt <marcelo.schmitt@analog.com> wrote:

> Some ADC front-ends group and send data from a single channel over a
> configurable number of LVDS serial lanes and may also need to perform a
> data frame calibration before capture can start. During a channel interface
> calibration, the front-end device driver usually requests the channel
> status multiple times to find out the optimal calibration point.
> 
> However, the backend channel status interface doesn't provide which
> specific serial lane or data frame flagged errors when they occur. The lack
> of error source information prevents proper calibration of channels
> comprised of multiple serial lanes.
> 
> Instead, the backend may have a separate error source mask configuration to
> restrict which digital interface source will have its errors reported
> through iio_backend_chan_status(). With that, each serial lane can be
> calibrated independently, enabling multiple lane LVDS channels to be
> properly calibrated and supported.
> 
> Add a backend operation for selecting the calibration source (data lane or
> data frame) so that device drivers can perform the calibration of both the
> data frame and data lanes. Backends are expected to report every error
> source when IIO_BACKEND_CALIB_SOURCE_NONE is selected.
> 
> Signed-off-by: Marcelo Schmitt <marcelo.schmitt@analog.com>

Like normal for backend stuff I want some review from those more familiar
with it that I am!  Nuno for example.

Some sashiko feedback below and some stuff on ordering of the binding to deal
with as well.  Lots on the final patch that I haven't looked into.

Jonathan


> ---
> No changes in v4.
> 
>  drivers/iio/industrialio-backend.c | 28 ++++++++++++++++++++++++++++
>  include/linux/iio/backend.h        | 22 ++++++++++++++++++++++
>  2 files changed, 50 insertions(+)
> 
> diff --git a/drivers/iio/industrialio-backend.c b/drivers/iio/industrialio-backend.c
> index 7cc227818618..aaf11cceb145 100644
> --- a/drivers/iio/industrialio-backend.c
> +++ b/drivers/iio/industrialio-backend.c
> @@ -869,6 +869,34 @@ int iio_backend_interface_data_align(struct iio_backend *back, u32 timeout_us)
>  }
>  EXPORT_SYMBOL_NS_GPL(iio_backend_interface_data_align, "IIO_BACKEND");
>  
> +/**
> + * iio_backend_calibration_source_set - Select the monitored error source.
> + * @back: Backend device
> + * @source: Error source to monitor.
> + * @lane: Data lane to monitor. Only meaningful for when
> + *	  @source == IIO_BACKEND_CALIB_SOURCE_DATA_LANE.
> + *
> + * Some ADC front-ends group and send data from a single channel over a
> + * configurable number of LVDS serial lanes and may also need to perform a data
> + * frame calibration before capture can start. However, the backend channel
> + * status interface doesn't provide which specific serial lane or data frame has
> + * flagged errors when they occur. Instead, the backend may have an error mask
> + * setting to restrict which digital interface source may have errors reported
> + * through iio_backend_chan_status(). This is useful for channels that are made
> + * out of multiple physical data lanes so that each data lane can be calibrated
> + * individually.
> + *
> + * RETURNS:
> + * 0 on success, negative error number on failure.
> + */
> +int iio_backend_calibration_source_set(struct iio_backend *back,
> +				       enum iio_backend_calib_source source,
> +				       unsigned int lane)
> +{
> +	return iio_backend_op_call(back, calibration_source_set, source, lane);
> +}
> +EXPORT_SYMBOL_NS_GPL(iio_backend_calibration_source_set, "IIO_BACKEND");
> +
>  /**
>   * iio_backend_num_lanes_set - Number of lanes enabled.
>   * @back: Backend device
> diff --git a/include/linux/iio/backend.h b/include/linux/iio/backend.h
> index 93d5f2073cc3..5a59bc1025da 100644
> --- a/include/linux/iio/backend.h
> +++ b/include/linux/iio/backend.h
> @@ -76,6 +76,20 @@ enum iio_backend_interface_type {
>  	IIO_BACKEND_INTERFACE_MAX
>  };
>  
> +/**
> + * enum iio_backend_calib_source - Digital interface error source
> + * @IIO_BACKEND_CALIB_SOURCE_NONE: Report every error source.
> + * @IIO_BACKEND_CALIB_SOURCE_DATA_LANE: Report errors of a single data lane.
> + * @IIO_BACKEND_CALIB_SOURCE_FRAME: Report errors of the frame signal.
> + * @IIO_BACKEND_CALIB_SOURCE_MAX: Number of error sources.
> + */
> +enum iio_backend_calib_source {
> +	IIO_BACKEND_CALIB_SOURCE_NONE,
> +	IIO_BACKEND_CALIB_SOURCE_DATA_LANE,
> +	IIO_BACKEND_CALIB_SOURCE_FRAME,
> +	IIO_BACKEND_CALIB_SOURCE_MAX

Sashiko calls out that you aren't using this MAX value and perhaps should be.
Either use it or drop it ;)
https://sashiko.dev/#/patchset/cover.1798572990.git.marcelo.schmitt%40analog.com

> +};
> +
>  enum iio_backend_filter_type {
>  	IIO_BACKEND_FILTER_TYPE_DISABLED,
>  	IIO_BACKEND_FILTER_TYPE_SINC1,
> @@ -132,6 +146,8 @@ enum iio_backend_capabilities {
>   * @debugfs_reg_access: Read or write register value of backend.
>   * @filter_type_set: Set filter type.
>   * @interface_data_align: Perform the data alignment process.
> + * @calibration_source_set: Select the error source monitored during
> + *			    interface calibration.
>   * @num_lanes_set: Set the number of lanes enabled.
>   * @crc_enable: Enable direction-specific CRC handling.
>   * @crc_disable: Disable direction-specific CRC handling.
> @@ -190,6 +206,9 @@ struct iio_backend_ops {
>  	int (*filter_type_set)(struct iio_backend *back,
>  			       enum iio_backend_filter_type type);
>  	int (*interface_data_align)(struct iio_backend *back, u32 timeout_us);
> +	int (*calibration_source_set)(struct iio_backend *back,
> +				      enum iio_backend_calib_source source,
> +				      unsigned int lane);
>  	int (*num_lanes_set)(struct iio_backend *back, unsigned int num_lanes);
>  	int (*crc_enable)(struct iio_backend *back);
>  	int (*crc_disable)(struct iio_backend *back);
> @@ -240,6 +259,9 @@ int devm_iio_backend_request_buffer(struct device *dev,
>  int iio_backend_filter_type_set(struct iio_backend *back,
>  				enum iio_backend_filter_type type);
>  int iio_backend_interface_data_align(struct iio_backend *back, u32 timeout_us);
> +int iio_backend_calibration_source_set(struct iio_backend *back,
> +				       enum iio_backend_calib_source source,
> +				       unsigned int lane);
>  int iio_backend_num_lanes_set(struct iio_backend *back, unsigned int num_lanes);
>  int iio_backend_crc_enable(struct iio_backend *back);
>  int iio_backend_crc_disable(struct iio_backend *back);

