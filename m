Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634494;
	b=Jki9pBBOjx0TDjsLSihFd1IDp5Yi/wnVCLImao1UWCzBMe9umLg/5qbRfSrxm14Zbezj
	 xjNKZd1OcM5ahmg+ntiqJK2OoONAI/HCkKvgTzI86rYSNMJ6Yh774wSWj/Aj6fncOvbAg
	 0CAH1ZJotvq3j5GgpaC3e1EHrWNorhBU2zb2V8CYwPKef5m5mGe+dHdXRzST41s7kooZx
	 3EtaM7zIylPe8+wfA0xrX49eHj1ldlphpHmpEAyv9WuBq+SmWLlLGW4Uk6da2g4reva/o
	 rVismAPK+lJWtdi1VRrpQvirwLqop+dIT9mp7vzQohQEvf5I/Z2/Vl23yHGySymReAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634494;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=geZH6ufMO8XL9nK8PcNjOla2nG2PuVIA57kQVqpmFMo=;
	b=Cgd/jXuGRtQk6sxoTRlbDYOyOeAGVfAeS3cmLvt/o3XI8+4bzKBH0NiJXayLGkYLg1uy
	 qmmF9GY3tLgAThqlGN/6MoLTGLoKrMBYhPSGpuarMTgyaQCTiJrQqyI0w9zuPV8t7m8Rl
	 3eTVO41ElV39viAuHMBDv0deUU9BAxX1Qq4iLnI0INvHFy4bYudKCJAC2MQP++k4+iU7/
	 NSgPEBI7BYVBvTLiuaTI7otChbWqKKkqW/4Wf+/ugWd6GjS7D750G1MjFglndOVSgmHFX
	 h/R9FRnmJ/lEktgg26+FmBvJvnz0ULc3ewTklYTuvIp42XHkivEMfCoD9ys9f2zvO3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LrOn3gxk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8743E606A31F;
	Wed, 30 Dec 2026 12:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LrOn3gxk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52D101F000DA;
	Wed, 30 Dec 2026 12:41:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798634494;
	bh=geZH6ufMO8XL9nK8PcNjOla2nG2PuVIA57kQVqpmFMo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=LrOn3gxkhwTMutQLuk8XRfop/akJjdLbHeUTUsS+fg+PVHkyPxCDpb2Bx/M82e5MF
	 3fxkcGQW0d4bVboz79V4gk2qoJD32OJEntiDBpw69Fk/mwAGbbu+zZ1lwBu2kK9fF5
	 M/xP4d5bEOtQJFYss22yk+h+HyQQoVBS9AFmMSeATDscuN9+zTZGEECM6pJYXYE7tv
	 qz+KqZpe5h/MtvwfEqPUdu8XXe+cjDO6kOrGpVXzRb5ZOrs0K6q7UATX4Uk6/pke8e
	 uZk0ObsHNV5VA66KCtfu2rFSQVLR0gV9pKm04PmXgSh5CmpcGTy5jZgiFnrC3ppP3i
	 HVfQTZ6NBjjbA==
Date: Wed, 30 Dec 2026 12:41:25 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Lee Jones <lee@kernel.org>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Frank Li <Frank.Li@nxp.com>, Carlos Song <carlos.song@nxp.com>, Adrian
 Fluturel <fluturel.adrian@gmail.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/3] iio: magnetometer: mmc5633: Use DMA-safe buffers
 for I3C transfers
Message-ID: <20261230124125.4e8062ee@jic23-hlaptop>
In-Reply-To: <ax_CKEgVoC4Ytgfq@ashevche-desk.local>
References: <20261213155700.3055130-1-lee@kernel.org>
	<20261213155700.3055130-2-lee@kernel.org>
	<ax_CKEgVoC4Ytgfq@ashevche-desk.local>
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

On Mon, 14 Dec 2026 12:17:12 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Sun, Dec 13, 2026 at 03:56:33PM +0000, Lee Jones wrote:
> > mmc5633_read_measurement() and mmc5633_read_raw() pass stack-allocated
> > buffers (data_cmd, status, and buf) to i3c_device_do_xfers(), which
> > violates DMA mapping requirements for I3C controllers that use DMA.
> > 
> > Move all three transfer buffers to the end of struct mmc5633_data with
> > __aligned(IIO_DMA_MINALIGN) on the first buffer (since all three I3C
> > transfers are strictly sequential under data->mutex), and read the
> > measurement result out of data->buf while still holding data->mutex.  
> 
> ...
> 
> >  	case IIO_CHAN_INFO_RAW:
> >  		scoped_guard(mutex, &data->mutex) {  
> 
> Use guard()() instead. (You will need to make the scope for the whole case with that.)

Applied with this diff to the fixes-togreg branch of iio.git.

diff --git a/drivers/iio/magnetometer/mmc5633.c b/drivers/iio/magnetometer/mmc5633.c
index 186aad1757c5..4f33b2f28226 100644
--- a/drivers/iio/magnetometer/mmc5633.c
+++ b/drivers/iio/magnetometer/mmc5633.c
@@ -324,20 +324,20 @@ static int mmc5633_read_raw(struct iio_dev *indio_dev,
        int ret;
 
        switch (mask) {
-       case IIO_CHAN_INFO_RAW:
-               scoped_guard(mutex, &data->mutex) {
-                       ret = mmc5633_read_measurement(data, chan->address,
-                                                      data->buf,
-                                                      sizeof(data->buf));
-                       if (ret < 0)
-                               return ret;
+       case IIO_CHAN_INFO_RAW: {
+               guard(mutex)(&data->mutex);
+
+               ret = mmc5633_read_measurement(data, chan->address,
+                                              data->buf, sizeof(data->buf));
+               if (ret < 0)
+                       return ret;
+
+               ret = mmc5633_get_raw(data, chan->address, data->buf, val);
+               if (ret < 0)
+                       return ret;
 
-                       ret = mmc5633_get_raw(data, chan->address, data->buf,
-                                             val);
-                       if (ret < 0)
-                               return ret;
-               }
                return IIO_VAL_INT;
+       }
        case IIO_CHAN_INFO_SCALE:
                if (chan->type == IIO_MAGN) {
                        *val = 0;


> 
> > -			ret = mmc5633_read_measurement(data, chan->address, buf, MMC5633_ALL_SIZE);
> > +			ret = mmc5633_read_measurement(data, chan->address,
> > +						       data->buf,
> > +						       sizeof(data->buf));
> >  			if (ret < 0)
> >  				return ret;
> > -		}
> >  
> > -		ret = mmc5633_get_raw(data, chan->address, buf, val);
> > -		if (ret < 0)
> > -			return ret;
> > +			ret = mmc5633_get_raw(data, chan->address, data->buf,
> > +					      val);
> > +			if (ret < 0)
> > +				return ret;
> > +		}
> >  		return IIO_VAL_INT;  
> 

