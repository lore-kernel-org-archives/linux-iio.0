Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.53.107
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646653;
	b=fkdCqZmKYhCCPqWBfrR9vNXB8Dsk5hXGSzHsXvzifNnjjKremOC+pLo0V8GufxBAunIf
	 yXPVy9wueWGCcd3fepMbTJkBlDTkc/NopBKYaHQ1q0L2vI/7bi1r8OkGYWsugUMkRZBHI
	 8EGp4OkdL2Bkq0jdYdcFNFMjUbtN9JlG6B0ssDK+phxQYDKdWaChvb8LhcYtIUxLJIiJq
	 750XkJcouaSukC1OakzYOAltWMP8P7wzrZ14Wv68NwarcHV3YGkxPtLO0T7e0kvjNUuKR
	 R8pEYddz5CDZuhqit3tc+7o1PLydiPfMEnV0EmJU4kste4ifTK8owhpnewRXJ/YIyng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646653;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=RQysrJ2kCgfQHVGvbPi4IkSAT32FO0ehg1Wu76CQHdM=;
	b=NsCXIk1UVAs7vijOoyys0DrFxTH+Wl1IDvxie0WvcD2crMV4vBtyLfQs53VgahJ1dk5E
	 Nzmd3xjO3muLyS1ZmigVDf0dm6sS+HXAgE/MLJ7q37iQIreMenoK8nU3ROIdbcItngYRa
	 hxWh4yqQfBnZsSmVanbUd2qzezFhZkSwL4vbeXzH+1b+hc1zyHAVw9fz+dIC/CKfrPQgJ
	 YqLH7O6W7c2XxLWUrDECrAKnhPtsixVwgGAwZdDmE+2tj093p9oBq2gAV6GVKpgk6wPmI
	 fjzYOQX63hOQJmZud/wAUuAkougzfc1zuhGempCnmdtX/fB5wZ9eE9aaFBPtfyzst9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=jep7BtRf;
	arc=none smtp.remote-ip=160.236.53.107
Received: from mail-m16023653107.xmail.ntesmail.com (mail-m16023653107.xmail.ntesmail.com [160.236.53.107])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5918D606A32D;
	Mon,  7 Dec 2026 12:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5918D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=jep7BtRf
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7002b5dd5;
	Mon, 7 Dec 2026 20:30:39 +0800 (GMT+08:00)
From: Damon Ding <damon.ding@rock-chips.com>
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	William Breathitt Gray <wbg@kernel.org>,
	Lee Jones <lee@kernel.org>
Cc: Amin Gattout <amin.gattout@gmail.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Michael Riesch <michael.riesch@collabora.com>,
	Alexey Charkov <alchark@flipper.net>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	linux-rockchip@lists.infradead.org,
	linux-pwm@vger.kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	Damon Ding <damon.ding@rock-chips.com>
Subject: [PATCH v6 0/5] Add support for Rockchip PWMv4
Date: Mon,  7 Dec 2026 20:30:21 +0800
Message-Id: <20261207123026.2491912-1-damon.ding@rock-chips.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2507c18df03a8kunmc4eca8ca24fdcd
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHRgfVh8ZQhlOTx1CGBkeQ1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=jep7BtRflly/Dehmv0Q9aO8WU0ODz2bUIVKuGiCZ/ZedKiid4/Id+95qpqflCHPGJbm8aEyg7jsPWSjM4cnlc47rPsaHQCBFa9MPF8+Ob4t5gPc+YIjc2a7Rar2SMp2+4i/PhV2sc4vSkKe3fQa4Yx2YsUgZg8tEmKx211WNR5U=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=RQysrJ2kCgfQHVGvbPi4IkSAT32FO0ehg1Wu76CQHdM=;
	h=date:mime-version:subject:message-id:from;

Picked from https://lore.kernel.org/all/20260420-rk3576-pwm-v5-0-ae7cfbbe5427@collabora.com/
(Related plan [0])

The RK3576 introduces the PWMv4 IP. Compared to the previous Rockchip
PWM generations, each channel exposes several functions (PWM
generation, capture, ...) that share one register range, one set of
working clocks and one interrupt.

With reference to the implementation of the STM32 timers drivers
(drivers/mfd/stm32-timers.c, drivers/pwm/pwm-stm32.c), each channel is
modeled as a controller node with statically selected function child
nodes, so the individual features become separate hardware modules
outside the pwm subsystem.

This is the shape intended for the upcoming PWMv5 generation, where
these functions live in independent hardware blocks; keeping them as
separate function devices from the start avoids the extra duplicated
work that porting a single all-in-one MFD device to v5 would require.

For generations that already integrate capture (v3 and before, e.g.
RK3568), the existing dts configurations stay untouched; capture
support there is planned by overriding the compatible of those nodes
and implementing the driver with reference to the TI eCAP driver
(drivers/counter/ti-ecap-capture.c).

Tested on RK3576 EVB1 with a KingstVIS LA2016, using libpwm test tools
like:

  /data/pwmset -c 0..7 -p 0 -P 1000000 -D 200000
  /data/pwmset -c N -p 0 -P 0
  /data/pwmset -c 0 -p 0 -P 500000 -D 100000
  /data/pwmset -e -c 0 -p 0 -P 1000001
  /data/pwmround -c 0 -p 0 -P 333333 -D 111111 -v
  /data/pwmtestperf -c 0 -p 0 -P 1000000 -S 100
  echo 1 > /sys/devices/counter0/count0/enable
  cat /sys/devices/counter0/count0/count

Test results:
- All 8 PWM2 channels start output (1 kHz to 200 kHz, 25% duty).
- Disable settles at the inactive level after at most one period;
  repeated enable/disable cycles and reconfiguration while running
  behave.
- Non-divisible period/duty requests round per the documented rules;
  exact mode rejects unrepresentable requests with -EDOM.
- Multiple channels run concurrently on the shared working clock.
- Six counter captures fed by different output frequencies measure
  LPC/HPC level durations in working clock cycles and match theory
  exactly.
- No PWM_DEBUG warnings throughout.

[0] https://lore.kernel.org/all/68d54499-044c-45af-abbb-9aa7bc212db5@rock-chips.com/

Nicolas Frattaroli (5):
  dt-bindings: pwm: Add a new binding for rockchip,rk3576-pwm
  mfd: Add Rockchip PWMv4 core driver
  pwm: rockchip: Add support for PWMv4
  counter: Add rockchip-pwm-capture driver
  arm64: dts: rockchip: add PWM nodes to RK3576 SoC dtsi

 .../bindings/pwm/rockchip,rk3576-pwm.yaml     | 140 ++++++
 MAINTAINERS                                   |  13 +
 arch/arm64/boot/dts/rockchip/rk3576.dtsi      | 400 ++++++++++++++++++
 drivers/counter/Kconfig                       |   7 +
 drivers/counter/Makefile                      |   1 +
 drivers/counter/rockchip-pwm-capture.c        | 398 +++++++++++++++++
 drivers/mfd/Kconfig                           |  15 +
 drivers/mfd/Makefile                          |   1 +
 drivers/mfd/rockchip-pwm-v4.c                 | 203 +++++++++
 drivers/pwm/pwm-rockchip.c                    | 321 +++++++++++++-
 include/linux/mfd/rockchip-pwm-v4.h           | 142 +++++++
 11 files changed, 1638 insertions(+), 3 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
 create mode 100644 drivers/counter/rockchip-pwm-capture.c
 create mode 100644 drivers/mfd/rockchip-pwm-v4.c
 create mode 100644 include/linux/mfd/rockchip-pwm-v4.h

---

Changes in v6:
(YAML)
- Model the PWMv4 block as a multi-function controller node with
  function child nodes instead of a single PWM controller node.
- Add child bindings for the PWM generation and capture functions.
- Describe the clocks as controller working clocks, and select the
  source statically via "rockchip,clk-src".
- Drop the Reviewed-by tags, as the binding was substantially reworked.
(MAINTAINERS)
- Rename the section from "ROCKCHIP MFPWM" to "ROCKCHIP PWM".
(MFD)
- Replace the runtime MFD cell based feature arbitration with a static
  device-tree selection: the core owns the shared resources and
  populates real function child devices.
- Select the working clock source statically from "rockchip,clk-src"
  property instead of allowing it to be switched at runtime.
- Provide a regmap to the function drivers and drop readl()/writel()
  wrappers.
- Register the clock mux with devm_clk_hw_register_mux_parent_hws()
  and obtain the consumer clock with devm_clk_hw_get_clk(), removing
  the manual unregister path.
- Use dev_err_probe() on the clock mux prepare failure, drop the
  redundant ioremap error message, and acquire the clocks in a loop.
- Rename the instance data to "ddata" and name the header and Kconfig
  symbol after PWMv4 (rockchip-pwm-v4.h, MFD_ROCKCHIP_PWM_V4).
- Condense the shared register header to short Rockchip-style
  definitions.
- Refuse to probe if more than one function child is enabled, since
  the hardware mode is shared between functions.
- Enable the bus clock around the clock mux registration, since the
  common clock core reads the current parent from the controller's
  CLK_CTRL register while registering the mux.
(PWM)
- Merge the PWMv4 support into the existing pwm-rockchip driver
  instead of adding a separate pwm-rockchip-v4 driver.
- Drive PWMv4 through the waveform API, keeping the legacy revisions
  on their apply/get_state callbacks and selecting the ops per
  compatible.
- Bind to the "rockchip,rk3576-pwm-output" function child and use the
  parent's regmap and clocks instead of mapping registers directly.
- Drop the manual pclk enable/disable around register accesses; the
  parent's regmap gates pclk for each access.
- Remove the PWMv4 debug prints and include the shared
  rockchip-pwm-v4.h header.
- Rename the ns-to-ticks helper, clamp duty to the period, and enforce
  the period/duty/offset constraints.
- Enable the functional clock and take the rate lock before writing
  the registers, and disable the clock after the writes.
- Wait one full PWM period before disabling the functional clock, so
  the output settles at the inactive polarity (as done downstream).
- Latch the parameter registers with the CTRL_UPDATE strobe before
  setting PWM_EN/PWM_CLK_EN.
(COUNTER)
- Bind the counter to the "rockchip,rk3576-pwm-capture" function child
  instead of relying on the MFD core to create a platform device.
- Obtain the shared registers, clocks and interrupt from the PWMv4
  core device.
- Use regmap_read()/regmap_write() instead of the removed
  readl()/writel() helpers.
- Keep the APB clock enabled while capture is running, as the capture
  interrupts require it.
- Enable the functional clock and take the rate lock before
  programming the capture registers, and release them after stopping
  capture.
- Model the PWM clock and PWM input as separate Signals, use a rising
  edge action for the clock and none for the input, and implement
  action_read().
- Drop the redundant double negation in the enable comparison.
(DTSI)
- Model each channel as a PWMv4 controller node with function child
  nodes in the SoC dtsi.
- Add a PWM generation child and a capture child per channel.

-- 
2.34.1
