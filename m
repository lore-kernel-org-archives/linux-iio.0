Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797634113;
	b=VuTlKFS8u7HyeBnCvI9sSrKg6lcZNsVuxEvrZiSFGgE70AhTPLdio/N6Rv4Y79twcKDE
	 Mr6p/BGv2Eu3K7YFcMku5fdGmSykOg9qel3aAdZuTnMc0A8LrAWqyoUnYa/9n+/LJrwEX
	 GvKd0qBMdf33gqKkgfzTH177bhAna8WCEivKnqZkgc3rEBlKFr7MQqMno6DUAsuLuQ/NI
	 SFwFHbGUPFCyNBBBKhYB40IfdjzC1kGYw9nESCtyYmeQt00bkH7lAG/r80ANSYmafuShI
	 6hVpD+Ze9ckInZnWFurUd41buHK7GpTw0x4Tmp0u/ra2xNKw5/KIiFOwljG6JG1XAcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634113;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=goRTXG2nsVU5/hxCoRim4cXuGZtzmkyCavXOuSXZMRA=;
	b=g8sawiQXcCoyjP3VZ71v1P4pUOwmL+kvqvM3xTPxgwW397HCbH+ujMuN6Kk3zcynbj8t
	 IUYSW2Bx2koM40ORVsIZOY2AFX4sMN20LHTn4bow+UoZH3tL/8YdQOROjJPxXpwoGS9oh
	 ursV9AhVtqtQKp2oqhD3TTcdQUKa49ONPaayYmzx5S3i7uc81GkVGq1GxnSs+6bgd16SO
	 qbv55QN1ZFj+fdBPcM+PpN7A1/PJN158m9RtWyUEBeh8mMXSZcgsLgwtW7LMN089FGOWg
	 G40iFQfqzKDlGLXDPD7a8SXGp6fVVEKEITZUYW1EzePKB2Lha5MZiSAVPYwTwEJKLmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UNYFfVhz;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E278B606A32D;
	Fri, 18 Dec 2026 22:48:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E278B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UNYFfVhz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797634113; x=1829170113;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=goRTXG2nsVU5/hxCoRim4cXuGZtzmkyCavXOuSXZMRA=;
  b=UNYFfVhzRX3hQyJZUOgv35h/05Sg/XmlFX4kYqh8i2qLlkKo0Bv3HcIg
   vobJlRRfDeoQb6YGX/LQPIPZQ/rQ5XBZFoZ2NcpVLm5fqSjYG2CKxx5Vq
   Rusfb38GNX0HRgpOjOO9nKso8J4AB7E5+/02+1XTBEzZxU5glt0uL22z8
   HxGbFnp18WBu5WJELX+dh6I51JNP/QM1yMYqwp+/1w/Nb+uVniFjob4eV
   00/fn58m7wcdvAWj1XEqlAUyUzNJxZimWqsHeZa6Bvq+uv7wl3EHBEet5
   g46zckTQu84tWkQqyUpK4uMJ03+Ss2A0U6ZDD+6QDn81T2R7gp+GlB4As
   A==;
X-CSE-ConnectionGUID: gT5ccYgASjeuYT3ySOkd1Q==
X-CSE-MsgGUID: uPm+C+5lRUG7eQNPhFdXrg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6935604"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6935604"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:48:33 -0800
X-CSE-ConnectionGUID: srL8fjycQCeOw5fo4jUOOQ==
X-CSE-MsgGUID: C055C369RnuQCMs3PbweEA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18176119"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:48:29 -0800
Date: Sat, 19 Dec 2026 00:48:26 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: nanami@yosoro.hk
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Siratul Islam <siratul.islam@linux.dev>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] iio: imu: Add driver for QST QMI8658C
Message-ID: <ayW4OmfHo2NAMdKc@ashevche-desk.local>
References: <20261218-qmi8658-v2-v3-0-9fa5c570c5ac@yosoro.hk>
 <20261218-qmi8658-v2-v3-2-9fa5c570c5ac@yosoro.hk>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-qmi8658-v2-v3-2-9fa5c570c5ac@yosoro.hk>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 18, 2026 at 01:14:23PM +0800, NanamiKite via B4 Relay wrote:
> 
> Add an I2C IIO driver for the QST QMI8658C 6-axis IMU, supporting
> 3-axis accelerometer, 3-axis gyroscope, and die temperature reads along
> with scale, shared 6DOF ODR configuration, and mount-matrix.
> 
> This initial submission covers I2C direct-mode reads and keeps both
> sensors enabled while bound; hardware FIFO buffering and runtime PM are
> left for follow-up patches.

...

> +#include <linux/array_size.h>
> +#include <linux/bitfield.h>
> +#include <linux/bitops.h>

> +#include <linux/bits.h>

No need, it's guaranteed by bitops.h.

> +#include <linux/cleanup.h>
> +#include <linux/delay.h>
> +#include <linux/dev_printk.h>
> +#include <linux/device/devres.h>
> +#include <linux/err.h>
> +#include <linux/errno.h>
> +#include <linux/i2c.h>
> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/regmap.h>
> +#include <linux/regulator/consumer.h>
> +#include <linux/time.h>
> +#include <linux/types.h>
> +#include <linux/units.h>

...

> +#define   QMI8658C_STATUS0_DATA_READY	(QMI8658C_STATUS0_ADA |		\
> +					 QMI8658C_STATUS0_GDA)

Better to read and maintain when written as

#define   QMI8658C_STATUS0_DATA_READY			\
	  (QMI8658C_STATUS0_ADA | QMI8658C_STATUS0_GDA)

Also you have a specific indentation, is it deliberate?

...

> +struct qmi8658c_data {
> +	struct regmap *regmap;
> +	struct iio_mount_matrix orientation;

I hope we will have a series that adds this to IIO core be applied for the next
cycle before any other driver.

> +	/* Serialize CTRL2/CTRL3 updates, raw reads, and mutable state below */
> +	struct mutex lock;
> +	unsigned int accel_fs_idx;
> +	unsigned int gyro_fs_idx;
> +	unsigned int odr_idx;
> +	bool ready;
> +};

...

> +static const struct regmap_config qmi8658c_regmap_config = {
> +	.reg_bits = 8,
> +	.val_bits = 8,
> +	.max_register = QMI8658C_REG_RESET,
> +	.rd_table = &qmi8658c_rd_table,
> +	.wr_table = &qmi8658c_wr_table,
> +	.precious_table = &qmi8658c_precious_table,

No cache? Why?

> +};

...

> +static int qmi8658c_read_raw_val(struct qmi8658c_data *data,
> +				 const struct iio_chan_spec *chan, int *val)
> +{
> +	struct regmap *map = data->regmap;
> +	__le16 raw;
> +	int ret;
> +
> +	guard(mutex)(&data->lock);
> +
> +	if (!data->ready) {
> +		unsigned int seen = 0, status;
> +
> +		/*
> +		 * Wait once for both sensors to produce their first sample
> +		 * after probe. Accumulate observed bits across polls because
> +		 * reading STATUS0 was observed on tested silicon to clear
> +		 * asserted bits (unspecified in Table 24).
> +		 */
> +		ret = regmap_read_poll_timeout(map, QMI8658C_REG_STATUS0,
> +					       status,

> +					       ((seen |= status) &
> +						QMI8658C_STATUS0_DATA_READY) ==
> +					       QMI8658C_STATUS0_DATA_READY,

This is hard to read. Better

> +					       QMI8658C_READY_POLL_US,
> +					       QMI8658C_READY_TIMEOUT_US);

	unsigned int mask = QMI8658C_STATUS0_DATA_READY;
	...
		ret = regmap_read_poll_timeout(map, QMI8658C_REG_STATUS0,
				status, ((seen |= status) & mask) == mask,
				QMI8658C_READY_POLL_US, QMI8658C_READY_TIMEOUT_US);

> +		if (ret)
> +			return ret;
> +
> +		data->ready = true;
> +	}
> +
> +	ret = regmap_bulk_read(map, chan->address, &raw, sizeof(raw));
> +	if (ret)
> +		return ret;
> +
> +	*val = sign_extend32(le16_to_cpu(raw), 15);
> +
> +	return IIO_VAL_INT;
> +}

-- 
With Best Regards,
Andy Shevchenko


