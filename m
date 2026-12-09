Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821101;
	b=nN/hkO44QHyeRPxtmASrbp+EwMcHY4SNAOjA9OuOdggJgGfdusp92AR8VCaZWmPF/CKS
	 1qLdRXonQ5J9IrBrLhAKWT3Uousu0APFScXe56b/mn0LWb5fhkIKuCN5Fn90bvEeO0SlH
	 P63f03FEFrveLUTkf2O336SEgeYVIMLOMTZxNkesZ7LIso+k/svmFX5syZnd7qW2htAqA
	 +sS6ZIfOo8uHGXzBxRymScbdO7K1jvYcWs+qYJecziCM7uCGm8v0mqjQvmfTZSUSoi/pZ
	 Md5TCHZAgVWFKj5yKzgJQin0W8MznXuCESWTxL9Qiufz4ckdRAE3MzABSsXFsLNbgEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821101;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=fTWTU3f+WPIDHkrk0LDJxcgTsa4p6kN8NfGPDQdFd9A=;
	b=hNQrPMszmqOpQ8rH06Q+S8oR3vWbpXXFYsP05yQ6yQ1T3vfGcuQEml3Pl0iPL0dmB48d
	 cAeiI0lw2Rnk/BekfEEFuAwElkqpHGEmCipmeD9iPJggigORdUMN+eJXtIc0CLasFVDzx
	 mTJHPlk83VLZRCPfPHb2dhC46a/OLJgPZgMAg9SPJqz3ZbYlCdLIMDGtdIX9l43oRepVa
	 A4eyH57kO1/V+z2cF8aPrszizjcu3MhCMIEoKDVXEy2BbfEJe4DzTEV2X/m4d87JLc2RB
	 KypE7B+2Zcb5eq6RoCMTyGBa+8SfQnFKxrKMg0nLisXdhA/ZInW0AHpb9HwcSJ+VzZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XvDP736f;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B22E1606A338;
	Wed,  9 Dec 2026 12:58:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B22E1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XvDP736f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796821101; x=1828357101;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=uj0GCfRmDoQA7IDNXTGvA3ISbZ2TMS1ZDnjVLc8yTpo=;
  b=XvDP736frk4y5uttwVjJWtcimWTXKnVvt4eRNNUfHkMP9UpArD5B6o+L
   QwsTgNY0///rG9IRal56FfKe5n4QvvWIVkUT+PB5slrJFqWP8BOP5qSDW
   CliPTXYmez7TgVT+5wyNn+6hAcESkNUV1B3W67hppDZLNY2IJhAib9h7K
   MvJsidtVHoaXe/yD6Ett0UrTfuBKr6tATPTlK8JkSGaDfgQIkt1jvuQT+
   5gvT3rX74UAKL0fvOFNz4dwWFuXZcbl28YMLWWrs2vqJ2+b8m+md/m/xG
   0RxKQtSMpkFsVbgf337/YTd3QHIdyqi3mVd84dgQsGC30f95ssqPCRhsi
   A==;
X-CSE-ConnectionGUID: Do/dBM+bQ5i9DXu0zGA6sg==
X-CSE-MsgGUID: dWzXVZI0RFWxeTzgpKYR+w==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="546308"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="546308"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 04:58:20 -0800
X-CSE-ConnectionGUID: qJfMmmTjRBab8dwSzucomw==
X-CSE-MsgGUID: ebCOZLQxTM+gSQ8EPx3PcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15363637"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa003.fm.intel.com with ESMTP; 09 Dec 2026 04:58:16 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbHFM-000000002pb-0Chh;
	Wed, 09 Dec 2026 12:58:12 +0000
Date: Wed, 9 Dec 2026 20:57:22 +0800
From: kernel test robot <lkp@intel.com>
To: Damon Ding <damon.ding@rock-chips.com>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	William Breathitt Gray <wbg@kernel.org>, Lee Jones <lee@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, Amin Gattout <amin.gattout@gmail.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Michael Riesch <michael.riesch@collabora.com>,
	Alexey Charkov <alchark@flipper.net>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	linux-rockchip@lists.infradead.org, linux-pwm@vger.kernel.org,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev, Damon Ding <damon.ding@rock-chips.com>
Subject: Re: [PATCH v6 3/5] pwm: rockchip: Add support for PWMv4
Message-ID: <20261209204812.UTEX10EL-lkp@intel.com>
References: <20261207123026.2491912-4-damon.ding@rock-chips.com>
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
In-Reply-To: <20261207123026.2491912-4-damon.ding@rock-chips.com>

Hi Damon,

kernel test robot noticed the following build errors:

[auto build test ERROR on rockchip/for-next]
[also build test ERROR on lee-mfd/for-mfd-next robh/for-next linus/master v7.4-rc6 next-20261208]
[cannot apply to lee-mfd/for-mfd-fixes]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Damon-Ding/dt-bindings-pwm-Add-a-new-binding-for-rockchip-rk3576-pwm/20261207-203022
base:   https://git.kernel.org/pub/scm/linux/kernel/git/mmind/linux-rockchip.git for-next
patch link:    https://lore.kernel.org/r/20261207123026.2491912-4-damon.ding%40rock-chips.com
patch subject: [PATCH v6 3/5] pwm: rockchip: Add support for PWMv4
config: sh-allmodconfig (https://download.01.org/0day-ci/archive/20261209/20261209204812.UTEX10EL-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261209/20261209204812.UTEX10EL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261209204812.UTEX10EL-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

ERROR: modpost: drivers/pwm/pwm-rockchip.ko: symbol '__udivdi3' undefined!
>> ERROR: modpost: drivers/pwm/pwm-rockchip.ko: symbol 'clk_set_rate_exclusive' undefined!
ERROR: modpost: drivers/net/mdio/mdio-cavium.ko: symbol '__delay' undefined!
ERROR: modpost: drivers/media/i2c/tc358746.ko: symbol 'devm_of_clk_add_hw_provider' undefined!
ERROR: modpost: drivers/media/i2c/tc358746.ko: symbol 'devm_clk_hw_register' undefined!
ERROR: modpost: drivers/media/i2c/tc358746.ko: symbol 'of_clk_hw_simple_get' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
