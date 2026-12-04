Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414456;
	b=NiTSd2oYbEwL0LXP7OJkX119/ilV1u3crTlBYMkyJqplEnG8CKg6CYsf1WVcfSnPV9LS
	 JF+kimekf3JhlwpTZvgqEnKVEOICHxKXFqkVVY34DJnYtqjbXT3Ie62BXnP+5ux+tZUxr
	 6FpoHXNB0mSCuIgkgL9+en6tKYfQLsDFIvv1I97oNaZ3pbSGhNBD+R0ZAoU2gdSWaZPDi
	 7872QlGcT/Lu3ebxvI+0mBzLU+7ieY54RL/vrWvfE6k8fzJvVX5ighiWIto88C+pmWRgk
	 rQB6PjrppDb+ou6GzbqjxMYc6qneely8R6LtuewmdW4V+EdT1tXkYgp5e+xcKXk1s/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414456;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QHG8iUzQ4YYfNMwfClEehOQTRWS1ui7b2bekw/qRHns=;
	b=tFLfAxLLR9BeX0dvRJ11zfCNF8VZcLcvfrxPQK2KxicOWwYARrebRbXjIgNfkWozWM8p
	 ZEcy+5MpH1+i074Uhe6DuvwHOXh4rkH1cZWaqYZTF7e6J8+HHLkQFminvL2/84cyzlA97
	 +manx0boXsm7sqRLtFJovVsF4ql2l4AotZ0qJ6tJ4JRePb1qcArwg6bPWiL4Vx1cntSGq
	 DD6xLwIQ7Bp7MwZu09AX8SvfJcFQUZIX9pT448XqhncM0dcbcC65hbdAmFw91Tu5t1pPV
	 y3E8kR+kn68dEgvGuSaCDzfqL01Vb1Ks73WY4T0yPnkcr6LC1ujdMkC6gy+pOF/4JvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdcrppD0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55FA9606A322;
	Fri,  4 Dec 2026 20:00:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdcrppD0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66BEC1F00936;
	Fri,  4 Dec 2026 20:00:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796414456;
	bh=QHG8iUzQ4YYfNMwfClEehOQTRWS1ui7b2bekw/qRHns=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=DdcrppD0wHTA2twZs5O1++qb2UrbUwmRO4eZBjM9081wkD1m2hFYCN+LBp6z/mcT4
	 +s10/cB4Kirk3UOzAvowRgZaLhJvD2RxsQyNDrZDmfNgjRrB196MdpUKrBbNKA/3Vf
	 T0DWA5+re0tspysPBphsPjnyd7tgKdmbaLnCEEEvN+HRKAUG3BFr/okxgD1n82yX1N
	 fV7OTwsb38bjju+4t0qMKyir5sByposyL1BTGNvjibTuZUwL5qVL0G9D2ID2XeaIfu
	 7ECVK5EJSPAJ+OicWaU+BOuU0tHX+kBSnuMaI5bUF7JKuXYR6kiSyYL5A0HJZvcUYW
	 WDVrGRKo3KgRQ==
Date: Fri, 4 Dec 2026 20:00:47 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: <Varshini.Rajendran@microchip.com>
Cc: <ehristev@kernel.org>, <dlechner@baylibre.com>, <nuno.sa@analog.com>,
 <andy@kernel.org>, <robh@kernel.org>, <krzk+dt@kernel.org>,
 <conor+dt@kernel.org>, <Nicolas.Ferre@microchip.com>,
 <alexandre.belloni@bootlin.com>, <claudiu.beznea@tuxon.dev>,
 <srini@kernel.org>, <marcelo.schmitt@analog.com>, <radu.sabau@analog.com>,
 <joshua.crofts1@gmail.com>, <jorge.marques@analog.com>,
 <Jonathan.Santos@analog.com>, <jishnu.prakash@oss.qualcomm.com>,
 <antoniu.miclaus@analog.com>, <duje@dujemihanovic.xyz>,
 <mazziesaccount@gmail.com>, <linux-iio@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v6 07/17] iio: adc: at91-sama5d2_adc: adapt the driver
 for sama7d65
Message-ID: <20261204200047.3d021cff@jic23-hlaptop>
In-Reply-To: <ba5925c3-4f08-4acb-bc1b-8e79bd74ad7a@microchip.com>
References: <20260806074024.531259-1-varshini.rajendran@microchip.com>
	<20260806074024.531259-8-varshini.rajendran@microchip.com>
	<20260815212113.65e60919@jic23-huawei>
	<20260907031716.0e5ceb9a@jic23-huawei>
	<ba5925c3-4f08-4acb-bc1b-8e79bd74ad7a@microchip.com>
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

On Wed, 2 Dec 2026 06:29:10 +0000
<Varshini.Rajendran@microchip.com> wrote:

> Hi Jonathan,
> 
> On 9/7/26 7:47 AM, Jonathan Cameron wrote:
> > EXTERNAL EMAIL: Do not click links or open attachments unless you know the content is safe
> > 
> > On Sat, 15 Aug 2026 21:21:13 +0100
> > Jonathan Cameron <jic23@kernel.org> wrote:
> >   
> >> On Thu, 6 Aug 2026 13:10:14 +0530
> >> Varshini Rajendran <varshini.rajendran@microchip.com> wrote:
> >>  
> >>> Add support for sama7d65 ADC. The differences are highlighted with the
> >>> compatible. The calibration data layout is the main difference.
> >>>
> >>> Update Kconfig help text to mention SAMA7 SoC family support.
> >>>
> >>> Signed-off-by: Varshini Rajendran <varshini.rajendran@microchip.com>  
> >>
> >> The Sashiko feedback on this one is interesting.
> >>
> >> https://sashiko.dev/#/patchset/20260806074024.531259-1-varshini.rajendran%40microchip.com
> >>
> >> The timestamp in the chan_spec array isn't the last one - the
> >> timestamp comes after it which is going to break in various
> >> unhelpful ways - as iio_push_to_buffers_with_timestamp() requires
> >> the timestamp to be the last scan index.
> >>
> >> in at91_adc_trigger_handler_nodma() there is a comment saying
> >> that it can only be used with voltage channels. That's fine but
> >> if they aren't useful, why are the scan_index values not -1
> >> which is how we hide those interfaces for channels for which
> >> buffered capture is not supported.
> >>
> >> Given you have the hardware set up, can you check if the
> >> scan_elements/*_en is there for the temp channel and
> >> that for cases where it is enabled, we get an error in the
> >> buffer preenable callback?
> >>
> >> So I think it's a false positive but fair enough given the
> >> current user interfaces seems likely to be rather odd.
> >>
> >> Please sanity check all this.  
> > This is still open.  I'm going to mark the series as expecting
> > a new version in patchwork as it's been sitting a while without
> > activity and loose track of status after a week or two!
> > 
> > Jonathan  
> 
> Apologies for the delay in response.
> 
> I did the sanity testing you asked for and below are the findings.
> 
>   - scan_elements & in_temp_en entries are present. in_temp_index = 31,
>     in_timestamp_index = 24.
>   - temp only: enabling the buffer fails with -EINVAL, but from the IIO
>     core, not from the driver. The temp channel has no scan_type
>     (storagebits = 0), so the scan is 0 bytes and the kfifo rejects it.

>   - temp + voltage1: also -EINVAL, for the same reason (the 0-byte
>     element makes the whole scan size 0).
>   - temp + timestamp: accepted, but every sample contains only the
>     timestamp. The trigger handler walks active_scan_mask up to
>     num_channels (26), so scan index 31 is never even looked at.
> 
> So I agree it is a false positive: the temperature channel can never
> deliver data in a buffer, so the timestamp is never misplaced. The 
> interface is odd though, since in_temp_en is offered at all. If you 
> would like it hidden (scan_index = -1), I can send that as a separate 
> cleanup patch. It needs the DT lookup to change too, because the thermal 
> sensor refers to the channel as <&adc 31> and at91_adc_fwnode_xlate() 
> matches on scan_index. It is the same on sama7g5.

I would like the scan_index = -1. As to the use of scan_index in xlate:
Can we special case that one channel in the of_xlate() with suitable
descriptive comment so we remember why this is being done?

Jonathan



> 
> >>
> >> One other thing inline.
> >>
> >> Jonathan
> >>
> >>  
> >>> ---
> >>>   drivers/iio/adc/Kconfig            |  2 +-
> >>>   drivers/iio/adc/at91-sama5d2_adc.c | 30 ++++++++++++++++++++++++++++++
> >>>   2 files changed, 31 insertions(+), 1 deletion(-)
> >>>
> >>> diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
> >>> index 3755a81c1efd..85b443853a08 100644
> >>> --- a/drivers/iio/adc/Kconfig
> >>> +++ b/drivers/iio/adc/Kconfig
> >>> @@ -647,7 +647,7 @@ config AT91_SAMA5D2_ADC
> >>>      select IIO_TRIGGERED_BUFFER
> >>>      help
> >>>        Say yes here to build support for Atmel SAMA5D2 ADC which is
> >>> -     available on SAMA5D2 SoC family.
> >>> +     available on SAMA5D2 and SAMA7 SoC families.
> >>>
> >>>        To compile this driver as a module, choose M here: the module will be
> >>>        called at91-sama5d2_adc.
> >>> diff --git a/drivers/iio/adc/at91-sama5d2_adc.c b/drivers/iio/adc/at91-sama5d2_adc.c
> >>> index 3e9feb824a66..c1e5139a058c 100644
> >>> --- a/drivers/iio/adc/at91-sama5d2_adc.c
> >>> +++ b/drivers/iio/adc/at91-sama5d2_adc.c
> >>> @@ -528,6 +528,15 @@ static const struct at91_adc_temp_calib_layout sama7g5_temp_calib = {
> >>>      .p1_scale = { .numerator = 1000, .denominator = 1 },
> >>>   };
> >>>
> >>> +static const struct at91_adc_temp_calib_layout sama7d65_temp_calib = {
> >>> +   .tag_idx = 1,
> >>> +   .p1_idx = 3,
> >>> +   .p4_idx = 2,
> >>> +   .p6_idx = 5,
> >>> +   .min_len = 11,
> >>> +   .p1_scale = { .numerator = 1, .denominator = 1000 },
> >>> +};
> >>> +
> >>>   /* Temperature sensor calibration - Vtemp voltage sensitivity to temperature. */
> >>>   #define AT91_ADC_TS_VTEMP_DT               (2080U)
> >>>
> >>> @@ -766,6 +775,24 @@ static const struct at91_adc_platform sama7g5_platform = {
> >>>      .temp_calib_layout = &sama7g5_temp_calib,
> >>>   };
> >>>
> >>> +static const struct at91_adc_platform sama7d65_platform = {
> >>> +   .layout = &sama7g5_layout,
> >>> +   .adc_channels = &at91_sama7g5_adc_channels,
> >>> +   .nr_channels = AT91_SAMA7G5_SINGLE_CHAN_CNT +
> >>> +                  AT91_SAMA7G5_DIFF_CHAN_CNT +
> >>> +                  AT91_SAMA7G5_TEMP_CHAN_CNT,
> >>> +   .max_channels = ARRAY_SIZE(at91_sama7g5_adc_channels),
> >>> +   .max_index = AT91_SAMA7G5_MAX_CHAN_IDX,
> >>> +   .hw_trig_cnt = AT91_SAMA7G5_HW_TRIG_CNT,
> >>> +   .osr_mask = GENMASK(18, 16),
> >>> +   .oversampling_avail = { 1, 4, 16, 64, 256 },
> >>> +   .oversampling_avail_no = 5,
> >>> +   .chan_realbits = 16,
> >>> +   .temp_sensor = true,
> >>> +   .temp_chan = AT91_SAMA7G5_ADC_TEMP_CHANNEL,  
> >> Is this ever used?  
> 
> No this is not used anywhere. v7 will have this dropped.
> 
> >>  
> >>> +   .temp_calib_layout = &sama7d65_temp_calib,
> >>> +};
> >>> +
> >>>   static int at91_adc_chan_xlate(struct iio_dev *indio_dev, int chan)
> >>>   {
> >>>      int i;
> >>> @@ -2632,6 +2659,9 @@ static const struct of_device_id at91_adc_dt_match[] = {
> >>>      }, {
> >>>              .compatible = "microchip,sama7g5-adc",
> >>>              .data = &sama7g5_platform,
> >>> +   }, {
> >>> +           .compatible = "microchip,sama7d65-adc",
> >>> +           .data = &sama7d65_platform,
> >>>      }, {
> >>>              /* sentinel */
> >>>      }  
> >>
> >>  
> >   
> 
> 

