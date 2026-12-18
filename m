Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636401;
	b=dfVnu2X7C52zOHMxqNZHB55M3BsprDne68LB2VWNbCMVYtl7x3uBYL0C5Q3P2KtK9y+A
	 Jejvu01U2p352Cbq1WOnka2jcLKKGI3enTAl/zfka1NoLRkJD+1I4ejVQRRpaQuK+vUTi
	 APtUTYRjQr/WJt29E9Zg9MK6VYmL+2iePJzcprll4dFgy0IC07v5hEcV5J7uPOqKYS+wW
	 xDqIuz1l2+y6Twxv/syyeyIwgaUb10PdqxFg8oRC5GGb9GVw217K4BmQ50HsiyXgrUTAv
	 h+7FBv2p4rgFi/okoeWLlEr61MFVFVheGfomwMEZY8jiEA9YPj78o9cBQUWxuMHt2hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636401;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=LtlxUeR4FLzqTA0KbRUaexQXkTNNOqWTOq3jNMiee9o=;
	b=h7uANTxTR3xLfE0V2NPSRQrc6YITqx08aZlkqiJmJEu9H+3P4jOccbwBNZUzSh099Z/U
	 Czi16Bn7RQUf3ceKYrF7UJ6zw0WYAGwdJ5zqMWz1wp+yhmZEYwu6b+kefXJ8E7KzKPs+N
	 gwzMkLvHk1L0IQkkgILYU+uPAiS8td7/6RzuyylW5hS9aCZZOmnHPJ0AcWC6Tp3FwQR5W
	 QxZGfa+uc6CfnhZvJLpDQhB8VX+Si/psjzQKGin6G+YlVVNclczBN2utA0z2+AWH5RwxJ
	 POz88qkuI4SX9GSxATH1Gd0CUTPYbWWd8uBCjscc5DOBfUkSMh+ZBcpry8P6qYxf/Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Tio0Jr0l;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2612B606A32E
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 23:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2612B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Tio0Jr0l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797636401; x=1829172401;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=LtlxUeR4FLzqTA0KbRUaexQXkTNNOqWTOq3jNMiee9o=;
  b=Tio0Jr0l69k+0OQwG4+qlF/6eoaNuO8EGn25P5SqUf2eMgYIWkfA03CP
   WELBcReSGqpyax2sVXvNPe/+zRf2WCPVYxDqTadZA/yHjgunoEo//rR2N
   yITrUVMDVzpa1jglVC3yuyxSUYXMD9eLzXhawSEzJ+g2CiaCIBf7xqOd9
   ZduQQGiCLL/cZq3022BOCM+VfDwLy4A99qx7F6BenPV4gAgcpBywQ5X9L
   2iiJFfavfqIV4GT96zOt9BXGCcmpw6BL09Vtfp5r5uJfy9W7SKlFTg7Vr
   1SW/3eGLjor1L5uHXJvjBzhRgy1yQM0jhZ++e8lvdPr2gKnwJfdO51lPb
   A==;
X-CSE-ConnectionGUID: s14lhSOZSDejnAFHj0UP3A==
X-CSE-MsgGUID: E+gsFgKTQpK/qbGXA8u7Fw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6833571"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6833571"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:26:41 -0800
X-CSE-ConnectionGUID: seYKW4nzSk+43qJOmnWqMg==
X-CSE-MsgGUID: DT4lRtn4RQuRaVuQlBnqTg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18281804"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:26:38 -0800
Date: Sat, 19 Dec 2026 01:26:31 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Qian Xiao <heyheyco@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andrea Collamati <andrea.collamati@gmail.com>
Subject: Re: [PATCH] iio: dac: mcp4728: Update cached channel data only on
 success
Message-ID: <ayXBJ-VrKeMsATDF@ashevche-desk.local>
References: <20261218000142.2516396-1-heyheyco@gmail.com>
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
In-Reply-To: <20261218000142.2516396-1-heyheyco@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 17, 2026 at 04:01:42PM -0800, Qian Xiao wrote:
> mcp4728_write_raw() mutates data->chdata[] before
> mcp4728_program_channel_cfg() sends the I2C transfer: IIO_CHAN_INFO_RAW
> assigns dac_value directly, and IIO_CHAN_INFO_SCALE updates ref_mode and
> g_mode via mcp4728_set_scale(). If the I2C transfer fails, the software
> cache retains values that never reached the DAC. Subsequent readbacks
> report the failed value, and powerdown exit, EEPROM store, or a later
> write to the other attribute on the same channel will program that
> uncommitted value into the chip because each Multi-Write frame carries
> all channel fields together.
> 
> Pass the target mcp4728_channel_data into mcp4728_program_channel_cfg()
> so mcp4728_write_raw() can stage updates in a local copy and commit the
> modified fields to data->chdata[] only after the I2C write succeeds.
> This matches commit 098a4c37dc88 ("iio: dac: mcp4725: Update the cached
> DAC value only on success").

...

> -static int mcp4728_set_scale(int channel, struct mcp4728_data *data, int val,
> +static int mcp4728_set_scale(struct mcp4728_data *data,
> +			     struct mcp4728_channel_data *ch, int val,
>  			     int val2)

Wrap on logical borders.

static int mcp4728_set_scale(struct mcp4728_data *data,
			     struct mcp4728_channel_data *ch, int val, int val2)

(note that the last line is exactly 80 characters).

...

>  	for (i = 0; i < MCP4728_N_CHANNELS; i++) {
> -		int err = mcp4728_program_channel_cfg(i, indio_dev);
> +		int err = mcp4728_program_channel_cfg(data, i,
> +						      &data->chdata[i]);
>  
>  		if (err)
>  			return err;

While at it, replace this awful pattern with more maintainable

		int err;

		err = mcp4728_program_channel_cfg(data, i, &data->chdata[i]);
		if (err)
			return err;

...

> @@ -480,7 +494,8 @@ static int mcp4728_resume(struct device *dev)
>  	data->powerdown = false;
>  
>  	for (i = 0; i < MCP4728_N_CHANNELS; i++) {
> -		int ret = mcp4728_program_channel_cfg(i, indio_dev);
> +		int ret = mcp4728_program_channel_cfg(data, i,
> +						      &data->chdata[i]);
>  
>  		if (ret)
>  			err = ret;

Ditto and so on...


-- 
With Best Regards,
Andy Shevchenko


