Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377684;
	b=pmJpJ/SiI59rR3tHeFQhCdgoOZj4HxWtEIMcuiekbGvWBR+OoIifTOvem82tTMJja/5o
	 m4rK9fpimeor7GYjp9Px/cHodXb7mjCZHDbDUwh6KO9hZ/wj/7wsozZNi4GrtVvB0WfU/
	 wPX3NIh7svBctUGumSMrd2lowDyXebUpmZG30u7BAEXkKuAVkct5wBhnHJfCUZaMiOiFX
	 5yXBk9vIzFDh2zkbJxkOMLLljKUq497ZSg23CE9zlQzqECI4P2zAOw8+oIMi3NOleef83
	 x/6qunA+68GB1A7ni+RMN6STm6A1zQTD7V9bx2dQjgns2Se7k5ANlmAuaXS//QPlykw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377684;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=oJJJv9q5H+PWi9dUAGmupixL1OxcJYbH6pYzxjF3fqg=;
	b=HfzWsasJoHmYOCNR/2cb1VF3U/WTFEkgabkr8DItX6d7E52V1EuXqB7y2+J7IYsVtNiS
	 9MPzC/CUM1mZnrjQIjQ2teqRmya867tF0EW4aMZm0u2H2m1g17+RoNtILKUfD0nH57nyP
	 gXCj7sJ3CoxsSMfA2Zu1WWLs3vN2MZK1f3yJB9BRGm34KSe2RvBtsPQ0p8k+DvMtinAqA
	 gMnGF+ZPPYk4XuYBwZBu71ZfZMkZYCvDPvKJqrbjrRF1Evy8T5IUfdr0Pz7IIC+7wpQBH
	 S8w6CaoAebp3eeJx+x3j+Dl4+133fHa7PKbO5jbYxojrkwAOjuiLBdAaD5iOi8/E72A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BVY+kG44;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1058606A322;
	Fri,  4 Dec 2026 09:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1058606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BVY+kG44
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796377684; x=1827913684;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=oJJJv9q5H+PWi9dUAGmupixL1OxcJYbH6pYzxjF3fqg=;
  b=BVY+kG4405fp90ZejSfsuKwGoLFzXbAiNcTPIlQ/icxefiQLNO1GL/Ps
   GpLvvfjlfwZj3gfx2pELaCKni0VX4Laa+QJ8Hk7VDzldQFfJBJJYOwqoI
   18A583k4xSKY22sIBQW9PSGt31JbZqzf7XfEL4mvioQGhul7TfYvfE0G3
   ECgVyPe/yhp1GXeDkMl/bvejU/5dyw9j9cIB6ow0HqRjCdooMtgLIhLsh
   PTiZAjV7VfF0OG/huj4aDpf9LRJ7QT5gH8W70HhHsqchVCWmK+fk7wyaz
   QugygIA8RJnoobDuZzy4qqALTagqzjG3BO96i15clYV4TqKxNzaXxyKVE
   Q==;
X-CSE-ConnectionGUID: Ni5y23jNSt6x7GcQPBZv6g==
X-CSE-MsgGUID: uL3btVI7TJSmcUAevzuh7A==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5255896"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5255896"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 01:48:03 -0800
X-CSE-ConnectionGUID: cVs5Q5QyRA2y5o+j6PnEog==
X-CSE-MsgGUID: ZgjXSRw4RcC5Zm1DSlNYfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14200764"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 01:48:00 -0800
Date: Fri, 4 Dec 2026 11:47:58 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: NanamiKite <nanami@yosoro.hk>
Cc: Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v1 0/2] iio: imu: Add support for QST QMI8658C
Message-ID: <axKMTowm7Jz04XbA@ashevche-desk.local>
References: <tencent_B56B88B0062C57D844D703DB526F00460A09@qq.com>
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
In-Reply-To: <tencent_B56B88B0062C57D844D703DB526F00460A09@qq.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 04:55:02PM +0800, NanamiKite wrote:
> This series adds a DT binding and an initial I2C driver for the QST
> QMI8658C 6-axis IMU (3-axis accelerometer, 3-axis gyroscope, and
> temperature sensor).
> 
> Right now it only covers direct sysfs reads, scale/ODR settings,
> mount-matrix, and vdd/vddio supplies. Triggers, FIFO, interrupts, and
> runtime PM can come later once the basic layout looks reasonable.
> 
> A few things I'd like feedback on:

First of all, please setup the email and patch sending on your side.
The three patches were sent as three different emails! No, we want
a single email thread (for example, --thread to `git format-patch` makes
this happen).

> - Keeping both accel and gyro enabled for now: the chip uses different
>   ODR tables for the same aODR register values depending on whether the
>   gyro is on or off. Leaving it in 6DOF mode keeps the ODR table simple
>   for an initial driver, or would you rather see separate modes from
>   the start?
> - Regulator startup delay: the datasheet lists t0 = 150 ms from power
>   up. Should probe() sleep after enabling supplies before reading
>   WHO_AM_I, in case a board actually switches them off?
> - Chip IDs: my QMI8658C module returns WHO_AM_I = 0x05 and
>   REVISION_ID = 0x7b (rev 0.9 datasheet says 0x79). The driver warns on
>   an unexpected WHO_AM_I rather than failing probe, and only logs
>   REVISION_ID at dbg level.

Why a brand new driver? You should research existing ones and if there are some
close enough explain, why they are not suitable to host this HW.

-- 
With Best Regards,
Andy Shevchenko


