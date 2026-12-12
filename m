Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073494;
	b=vlY6DlljQKzju8hSKaSLYcPJmqnevzndBV2sQubbxk49dSXz3jCNNyx4x+ZSeAXSjdLE
	 VSsvjXU3TWtQNzJNwwvO5gntORWun4ZnJ604w4xkiGQRQMneE46OxtqZL60RRo5QKCH8y
	 GosdPdDLHGCEv+k1tVBNxrxGnxZAhWh0VSj20dw7s/RurfLcc6/y+oIe7O9vTfZIMUjN/
	 H7S+D2UKUmyqWyWHxxYfDLRGYDK2igLFpRMNWMPUFPGU6heeOahX7ggA6gYw+epbex+Dg
	 levkRcdAt9TRl/VL0GBQVrwQjR6lWKgrNyUYyZS19jZgLf9fvwUbO+14y/i5EqBjo4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073494;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=gmx7HOQv/Dy9hIA8rKa4YLFeRZ0kzgl2GacUQKbhNYE=;
	b=wGYHKCLLmWs6fF0EPy5unzs/V8T5HEQz4fo0lKQ3VG3UJhfrcYiRsCVqom1GEs+jljG0
	 7x452UEiWLbYreVb/DzrMgpEU3bn9TKYkPgcVfXekn+84XUzaP+pSrbuDwFayrpQ3Gj8M
	 Cy8qqln7nLqdXEmf6EVm9ialmGJ5f9LIQexJh8huAh9xTKKJtXa7CM+epyH2K/u9bHtjw
	 4KUShkzTV+3V0otpadNWk0JFcJgFwYpiZJUz6eZ9P9PebigmfJVu9HpCHroM2M+Dqvd1c
	 dT+Qp6PdJ8d/2eGRxEtdiTXeqPJ7Tsa3JXd2PG1fwFTuL7pB6mH/tXBcMM5SPgRRs6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VtbBUrzF;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D93F8606A31A;
	Sat, 12 Dec 2026 11:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D93F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VtbBUrzF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797073494; x=1828609494;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=gmx7HOQv/Dy9hIA8rKa4YLFeRZ0kzgl2GacUQKbhNYE=;
  b=VtbBUrzFF2Bj9ZSQ71E11Qe7BiTfvDt9afBULfNSE5jZsAKITHUC4vXG
   JeiQ54T2ZtV2V9Mca+cnnmDnz0bldmJX16WVi7OxH64HO6KYeFa7Hh4X/
   yQRfMBT1eq/tjfe0beLQ2peyR4P24NXoBt0XbVInjPFGjwhpZFLJk8u10
   YhCZ2Z5hoeT1qvVk1ZTkkJgGfHtSDbvLkyDzcWDGFixSU6p4jqenwFIJR
   gfnyScrxKuYh9wMzHwpxySug+X70wrR2T9kk5Bw/nUitM9df65zBKc0Zi
   RLFh6efy+fyh4AYtYWJfPCdFNe3IxBeCC4Oz3a/NhxsHWms/1p4hyj5/D
   A==;
X-CSE-ConnectionGUID: B0RvFXUMSCulrhbTKtrCkQ==
X-CSE-MsgGUID: 1CB+nogDRX2SRcjaZtG5PQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6125715"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6125715"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 03:04:53 -0800
X-CSE-ConnectionGUID: 6i4sIPJNTAOOQ84Lo33V4g==
X-CSE-MsgGUID: XJOnOn9QRvGzp9ue3hm8qQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16651374"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.48])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 03:04:51 -0800
Date: Sat, 12 Dec 2026 13:04:48 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org,
	Kevin Tsai <ktsai@capellamicro.com>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Joshua Crofts <crofts@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH v3 1/3] iio: light: cm3232: power down the sensor with a
 devm action
Message-ID: <ax0qUHJzntmaneLi@ashevche-desk.local>
References: <20261212100252.119056-1-vineet789thakran@gmail.com>
 <20261212100252.119056-2-vineet789thakran@gmail.com>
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
In-Reply-To: <20261212100252.119056-2-vineet789thakran@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 12, 2026 at 10:02:50AM +0000, Vineet Thakran wrote:
> cm3232_remove() shuts the sensor down before calling
> iio_device_unregister(), so the sysfs attributes stay live for a
> window after shutdown. A read of in_illuminance_input in that window
> reads the ALS register of a sensor that is shut down, and a write to
> in_illuminance_integration_time rewrites the command register from the
> cached regs_cmd, which does not have CM3232_CMD_ALS_DISABLE set, and so
> turns the sensor back on after remove has shut it down.
> 
> Also, cm3232_reg_init() turns the sensor on during probe, but if
> iio_device_register() then fails, probe returns an error and the sensor
> is left powered on, because remove() is not called for a failed probe.
> 
> Register a devm action that shuts the sensor down once
> cm3232_reg_init() has turned it on, and use devm_iio_device_register().
> devm releases resources in reverse order, so on remove the IIO device
> is unregistered before the sensor is shut down, and a probe failure
> after the sensor was turned on also shuts it down. Drop the now unused
> remove() callback.

...

> +static void cm3232_disable(void *data)
> +{
> +	struct i2c_client *client = data;
> +
> +	i2c_smbus_write_byte_data(client, CM3232_REG_ADDR_CMD,
> +				  CM3232_CMD_ALS_DISABLE);

It can be simply one-liner

static void cm3232_disable(void *client)
{
	i2c_smbus_write_byte_data(client, CM3232_REG_ADDR_CMD, CM3232_CMD_ALS_DISABLE);

> +}

-- 
With Best Regards,
Andy Shevchenko


