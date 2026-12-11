Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961623;
	b=yQSI4TSA6r+3pqJOGeGJ5ragFjWeR2YP70xIfzcGE+WdOqWQEHMbnbNDqmNY8x1qZLVo
	 KgCVYEflXNannIqZ3hGm4fxHb/IKadvCMQU8B4rzxXZHZCpSIGxKflD5EjfqTxELSJSQ5
	 Of6VQXwO50NORwF61owuePCWjxmjXhL0mG1WyZpW/aMH0toReS2yOdF///BsmVPLMT+0M
	 rWDplWL1nMStWQp+RtEYRjR3sEu2eTCv7uS4dXwHLr0wCb3Oko4syh6BAHGipr4hzfXyx
	 VZo9e5YGlahImhNs3a3hpQY0jaZk1Pn3mox/xJSJKN2CaJdP9dFQA3D5OiFYUpsbnMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961623;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=q+KeK3fEJM2fCoWB81kC/69eZ/2LE9Bj/1vpvyILRg0=;
	b=YKxzRxDgZWDq/3cIkCj1MtVRkHibMogjO49THFrCSAWtT9w9dKHVKFFyZh+Pv6Ouh9Tf
	 b52Czk8B0NCIcO+SEQOEhhFhJJI9TbgYluPXJzC9kBeJhzX3hDYAh3ZoQxv/sqk5io8/d
	 XxrQWW8Ah4R+VEBlyY3r3W/EVe9OZwByFWmWAM2f7A7cPZ4IwpnwQk5C+aodDNGgt40SQ
	 ZguZtVkKWggDCysx5TacLHUsly3o2J91wOnOJOl/RYibYCa+97T8ELhwImsNjKcadI22k
	 2ac16ALY3wvUJTJYSa66ZmGP49dsaKOahgmEwyYOBNk5lSV2rgBMhukcCGo/24kNV2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=my99G3JE;
	arc=none smtp.remote-ip=91.218.175.152
Received: from mta0.migadu.com (out-152.mta0.migadu.com [91.218.175.152])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28252606A327
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 04:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28252606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=my99G3JE
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vpHeYaAOS/xa2HgVnEZ4+zd+Nx4RmbzVm09kAUaIlNQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796961620; v=1; x=1797566420;
 b=my99G3JEM0LMa2qd11qHsf/T8u4UKyEPOSuCoDl7x7yRLTIsj9yU+JvVd4QDrIZEergfoc26
 RIhEvzmIwhGjnKbgsi2kEx1Qv6D8b7N78xLVmJYojYPY4CaCnctYi22/DdNy4Mt1pigcbfcoiVF
 zKoOgRcs7WwowUUJpC9ewdJc=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 55e603c4698a34cd;
	Fri, 11 Dec 2026 04:00:18 +0000
X-Mizu-Trace-ID: 55e603c4698a34cd
X-Migadu-Flow: FLOW_OUT
Date: Fri, 11 Dec 2026 04:00:12 +0000
From: Akhilesh Patil <akhilesh.patil@linux.dev>
To: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: jic23@kernel.org, andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
	joshua.crofts1@gmail.com, maxwell@maxwelld.cc,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, akhileshpatilvnit@gmail.com,
	akhilesh@ee.iitb.ac.in
Subject: Re: [PATCH v2 2/2] iio: chemical: acd10: Add driver for ACD10 CO2
 sensor
Message-ID: <20261211040012.GB486261@u5ce4748bae3b54.ant.amazon.com>
References: <cover.1796211342.git.akhilesh.patil@linux.dev>
 <8aad2c61de154bd9ffc82aa94747da6fa8333687.1796211342.git.akhilesh.patil@linux.dev>
 <axEt2HAgqaBG5SC-@monoceros>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <axEt2HAgqaBG5SC-@monoceros>

On Thu, Dec 03, 2026 at 09:56:44AM +0100, Uwe Kleine-König wrote:
> Hello,
> 
> On Wed, Dec 02, 2026 at 12:25:22PM +0000, Akhilesh Patil wrote:
> > Add driver for Aosong ASAIR ACD10 carbon dioxide sensor.
> > Use serdev interface to communicate with sensor over UART.
> > Implement read co2, get software revision, get instrument number
> > commands.
> > 
> > Tested on TI am62x sk board on UART5 with 1200 baud rate.
> > 
> > Signed-off-by: Akhilesh Patil <akhilesh.patil@linux.dev>
> > ---
> >  MAINTAINERS                   |   7 +
> >  drivers/iio/chemical/Kconfig  |  10 +
> >  drivers/iio/chemical/Makefile |   3 +
> >  drivers/iio/chemical/acd10.c  | 389 ++++++++++++++++++++++++++++++++++
> >  4 files changed, 409 insertions(+)
> >  create mode 100644 drivers/iio/chemical/acd10.c
> > 
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index e8f06145fb54..a5d70cd11dda 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -3743,6 +3743,13 @@ S:	Supported
> >  W:	http://www.akm.com/
> >  F:	drivers/iio/magnetometer/ak8974.c
> >  
> > +AOSONG ACD10 CARBON DIOXIDE SENSOR DRIVER
> > +M:	Akhilesh Patil <akhilesh.patil@linux.dev>
> > +L:	linux-iio@vger.kernel.org
> > +S:	Maintained
> > +F:	Documentation/devicetree/bindings/iio/chemical/aosong,acd10.yaml
> > +F:	drivers/iio/chemical/acd10.c
> > +
> >  AOSONG AGS02MA TVOC SENSOR DRIVER
> >  M:	Anshul Dalal <anshulusr@gmail.com>
> >  L:	linux-iio@vger.kernel.org
> > diff --git a/drivers/iio/chemical/Kconfig b/drivers/iio/chemical/Kconfig
> > index b22afa1f6d59..2bbf49135997 100644
> > --- a/drivers/iio/chemical/Kconfig
> > +++ b/drivers/iio/chemical/Kconfig
> > @@ -5,6 +5,16 @@
> >  
> >  menu "Chemical Sensors"
> >  
> > +config ACD10
> > +	tristate "Aosong ACD10 CO2 gas sensor"
> > +	depends on SERIAL_DEV_BUS
> > +	help
> > +	  Say Y here to build Aosong ASAIR ACD10 CO2 (carbon dioxide)
> > +	  sensor driver.
> > +
> > +	  To compile this ACD10 driver as a loadable kernel module,
> > +	  choose M here: the module will be called acd10
> > +
> >  config AOSONG_AGS02MA
> >  	tristate "Aosong AGS02MA TVOC sensor driver"
> >  	depends on I2C
> > diff --git a/drivers/iio/chemical/Makefile b/drivers/iio/chemical/Makefile
> > index 2287a00a6b75..2187f596728c 100644
> > --- a/drivers/iio/chemical/Makefile
> > +++ b/drivers/iio/chemical/Makefile
> > @@ -3,7 +3,10 @@
> >  # Makefile for IIO chemical sensors
> >  #
> >  
> > +CONTEXT_ANALYSIS_acd10.o := y
> > +
> >  # When adding new entries keep the list in alphabetical order
> > +obj-$(CONFIG_ACD10)	+= acd10.o
> >  obj-$(CONFIG_AOSONG_AGS02MA)	+= ags02ma.o
> >  obj-$(CONFIG_ATLAS_PH_SENSOR)	+= atlas-sensor.o
> >  obj-$(CONFIG_ATLAS_EZO_SENSOR)	+= atlas-ezo-sensor.o
> > diff --git a/drivers/iio/chemical/acd10.c b/drivers/iio/chemical/acd10.c
> > new file mode 100644
> > index 000000000000..a77dde636ea7
> > --- /dev/null
> > +++ b/drivers/iio/chemical/acd10.c
> > @@ -0,0 +1,389 @@
> > +// SPDX-License-Identifier: GPL-2.0
> > +/*
> > + * ACD10 CO2 gas sensor driver
> > + *
> > + * Copyright (c) 2026 Akhilesh Patil <akhilesh.patil@linux.dev>
> > + *
> > + * Datasheet:
> > + * https://www.es.co.th/Schemetic/PDF/ACD10.PDF
> > + *
> > + * TODO additional features:
> > + *	1) single-point calibration feature.
> > + *	2) Sensor preheat wait feature.
> > + */
> > +
> > +#include <linux/array_size.h>
> > +#include <linux/bits.h>
> > +#include <linux/cleanup.h>
> > +#include <linux/completion.h>
> > +#include <linux/dev_printk.h>
> > +#include <linux/errno.h>
> > +#include <linux/iio/iio.h>
> > +#include <linux/iio/sysfs.h>
> > +#include <linux/iio/types.h>
> > +#include <linux/jiffies.h>
> > +#include <linux/mod_devicetable.h>
> 
> In his review of v1
> (https://lore.kernel.org/linux-iio/20261122192823.6a3430e6@jic23-hlaptop/)
> Jonathan wrote about <linux/mod_devicetable.h>:
> 
> 	Not needed any more unless something is wrong in the serdev
> 	header. These are now assumed to always come from the bus header.
> 
> With "These" refering to *_device_id 
> I confirm that <linux/serdev.h> indeed provides of_device_id (which is
> the only one used in your driver). As I'm working on removing that
> header, please drop it.

Understood. Thanks for clarification. Removed it.
Compiles clean on latest master.

With this -> 
https://lore.kernel.org/all/199ba71b4ac73f4b4d9f5d2be635c96eec73c70e.1782808461.git.u.kleine-koenig@baylibre.com/

device.h and effectively serdev.h gets *_device_id

> 
> > +static const struct of_device_id acd10_of_match_table[] = {
> > +	{ .compatible = "aosong,acd10", },
> > +	{ }
> > +};
> > +MODULE_DEVICE_TABLE(of, acd10_of_match_table);
> 
> Please also drop the , just before the closing }.

ACK.

Regards,
Akhilesh

> 
> Best regards
> Uwe


