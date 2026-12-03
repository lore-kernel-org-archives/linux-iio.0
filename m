Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295860;
	b=ZQ5PjpdVh6oidLAk0lukXRVteWSaATcdYkqDOR6c0mvPaQcwnsaTHQ3oan7mCm5pMinW
	 3J/eWHkTexINh2GQkkx3qg6/ESI23mstyWzx4IGtkzGhZeB+A6SnoQPxgFwUXejp2qWRw
	 P4Fa87rclbSqXSupYG8ENOJg4maaIR9TdK+KPXyAUfwVFnhQ7TrTCU8UInTN7oNbtEfMB
	 x8ci64Na7dcI+Ri+G05t9B3iNJhXXIIF8x4fmwGdLe44zPfDRngCY5O7u5iRzcWPsC8OI
	 EfY5A8BgaoSdKoLaOFsVg+eM5BsnNvQnh7zAIQOja4LC9JDGQiLv7lTw8s4BxEZ9vgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295860;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=iE0t+31N2H/xmfS/CZ9lR7kJsah8WT2UxPRdTTPWHEE=;
	b=4AE8x9bNiva0AoftJlOHPW+fUOZDjWWD+MEm2KKPTkP6BOfm0Re5kp/tXU21usdLAOOP
	 Ebm4KI77vw+bfEvIxXqXLTtD6QdFLQsJpu07Bc1BcyLW4HTyhSm9wkzpPiCT80N9oDoD1
	 R7FmnUyU3InFhnv514T1sg5MTs15j/qC/Qd+1JEBWEpR36zvLHoBHRyWr49gbmXUdtbno
	 RGm57NlK/QZEzsDKigld3t+0GbXUSj2zxQ3oohWxq8lxLjW7kEW9qJ2l6OcHjS1z9AHQj
	 NBqX/5ow+41LjvFws3mS+c45KDBrxRz6bVaA0F8gIRxkh0XyUnza+cjjlpBh5/bnUcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fxbpg2jc;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51429606A322;
	Thu,  3 Dec 2026 11:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51429606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fxbpg2jc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796295860; x=1827831860;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=iE0t+31N2H/xmfS/CZ9lR7kJsah8WT2UxPRdTTPWHEE=;
  b=fxbpg2jcDmc5EjvGSpHgMGZEShPAwlScpOja5TAE28CrYHqBAB/ATtFJ
   jcK5einRSD1g2JbI1RxqYxVx+GOrn06eZvrbaHHVFhZPu9R+bAe70yu0+
   9CW+MEZLndtktCahQ+ocAh6hTugJklWpbIcIbvmm/rLBGX2YngzWXWjfH
   svb80tX+3acfjpK46ZogD/c4ejSHJ9IYaXkTx06BGJwDLA9JuohI3PV1R
   eFAMtQNDCIKbgOBCeSflJEsVFRl98Z77wwJmICaen9Z883QE8dp+TWGfw
   vy+YNZdADci7K+lA0dNSY5oKXH45Z5cy6WfSdJRJWoVFXEn9gk1Sk/4q2
   Q==;
X-CSE-ConnectionGUID: DBnngKy9QfeOEXAc0ltblQ==
X-CSE-MsgGUID: taH2Ia/HRm+/hx96n95uMg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5189224"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5189224"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:04:19 -0800
X-CSE-ConnectionGUID: 78B1o5q8RbOfszobla5+bA==
X-CSE-MsgGUID: 0Iy2ZvPjTyiEWIDMiPuOGQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="15756672"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:04:18 -0800
Date: Thu, 3 Dec 2026 13:04:15 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: arina.kharlamova@mbzuai.ac.ae
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rui Miguel Silva <rui.silva@linaro.org>, linux-iio@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] iio: gyro: fxas21002c: Get the regulators from the
 sensor device
Message-ID: <axFMr_Re5D01glOk@ashevche-desk.local>
References: <20261201-s2p-lpr-iio-v1-1-dd9309a0c65d@mbzuai.ac.ae>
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
In-Reply-To: <20261201-s2p-lpr-iio-v1-1-dd9309a0c65d@mbzuai.ac.ae>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 01, 2026 at 11:27:02PM +0400, Arina Kharlamova via B4 Relay wrote:
> 
> fxas21002c_regulators_get() passes dev->parent to
> devm_regulator_get(). dev is the I2C client or SPI device, so its
> parent is the bus adapter or controller. The vdd-supply and
> vddio-supply properties of the sensor node are never used, and the
> regulator references are added to the bus device. They are not
> dropped when the sensor driver is unbound or its probe fails, so each
> probe adds two more.
> 
> Pass the sensor device.

Sounds legit as this is not part of MFD.
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


