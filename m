Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.209.128.212
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797066842;
	b=GabSRvw5opVNn1UPoPpOTaTw/0V9EhNrM09d3ORL8QRAeTRuyHRoQacnP615UssS8fk7
	 Wn4+xXKb/S+YG+SR/BT0E1Y3u44b3uVzVEX0WQtSQoQGB8NpkFZhYkeBTb8F97yJlKHK+
	 ic8TGfD4ECIDlLvdbg+jn74edwbIO8sneyB2KRm8qpbKf3Tuu3QsTCXpBhvw7wDcu63AC
	 A6QUA1YY+yGwCYLtIbhtjE7tDFfi2DEuf3BYELmTbDm0cbf/o2LVXlNLqU52fJ3nHNQWP
	 xWSLGvVK6RfEFmKx1VE/amzNdgRrz3I7h7V6TmydSTmHuAbck3yn8a5rZU6SWtZjJqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797066842;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=m/i0AeAayMJPTch/jMg8AVVKMgYXSdCHHYL5qecLcgI=;
	b=07Y7/y+QqtXYoWip4ZwC09OQn5J4MeBRIJ56H2Ka83nWsEOPUsN/gwIEEdqgk869xfZS
	 Bxhmrsh3yTUoc8qVITxpi+spv3U2Lzpyzij7dlODqiyq6WZDMtVNQ6nVs1y7j1e1mmmvp
	 SEb2+Z938+IiyyrSXQocSFl3Ur8en1sT/iblfK8XYmU/5564OwL4gJPSAWvhhu7prILEi
	 m4IgMe3vxRNWJUk/w4DToGuqv3IdYgdwXgmlLBPsvgF9mJht02tCzE0TgADCI8hyNzuMd
	 ATw8UQFTp9JoNy2of4iVi8HvniQC+0WXqXtKeTcTe3gTdQGaF83IPuVrt36tkNmU1cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=LR11FdWj;
	arc=none smtp.remote-ip=103.209.128.212
Received: from mail-m128212.netease.com (mail-m128212.netease.com [103.209.128.212])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ADEF606A31D;
	Sat, 12 Dec 2026 09:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ADEF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=LR11FdWj
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad68bfc;
	Sat, 12 Dec 2026 17:13:49 +0800 (GMT+08:00)
From: Damon Ding <damon.ding@rock-chips.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	William Breathitt Gray <wbg@kernel.org>,
	Lee Jones <lee@kernel.org>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Amin Gattout <amin.gattout@gmail.com>,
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
Subject: [PATCH v8 0/5] Add support for Rockchip PWMv4
Date: Sat, 12 Dec 2026 17:13:27 +0800
Message-Id: <20261212091332.2885891-1-damon.ding@rock-chips.com>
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
X-HM-Tid: 0aa26987b06803a8kunm3354a2ce259697
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGU9KVhpMTkpIH01KH0weSVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=LR11FdWjJ+zxatWgf5mN6TLv7EmI2pcWChEVSXXd/mIifE1PrjFZeI+9sQI0nj2BNes1REy1WLFHYyzG8l6zkwN7Ka3LgU+R5p11NW+GmV8g8OzLLQAvwlBhs2SeYZgga5TTCL7p96hVrDIoaRHF3bVY/R0secrWUGfHYhhHqjk=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=m/i0AeAayMJPTch/jMg8AVVKMgYXSdCHHYL5qecLcgI=;
	h=date:mime-version:subject:message-id:from;

Picked from https://lore.kernel.org/all/20260420-rk3576-pwm-v5-0-ae7cfbbe5427@collabora.com/
(Related plan [0])

The RK3576 introduces the PWMv4 IP. Compared to the previous Rockchip
PWM generations, each channel exposes several functions (PWM
generation, capture, frequency metering, A/B phase counting, IR
transmit, IR receive) that share one register range, one set of
working clocks and one interrupt.

Each channel is modeled as a single controller node. The function of a
channel is selected with the "rockchip,pwm-mode" property, which
defaults to PWM generation. This series implements drivers for PWM
generation and capture only; the remaining modes are rejected with
-EOPNOTSUPP until their drivers are added.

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
  cd /sys/devices/platform/soc/2add0000.pwm/*capture*/counter*
  echo 1 > count0/enable; echo 1 > count1/enable
  cat count0/count count1/count

Test results:
- All 8 PWM2 channels start output (1 kHz to 200 kHz, 25% duty).
- Channels set to capture via "rockchip,pwm-mode" enumerate their
  counter device and count from the first enable.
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

Damon Ding (3):
  dt-bindings: pwm: Add Rockchip RK3576 PWMv4 controller
  mfd: Add Rockchip PWMv4 core driver
  pwm: rockchip: Add support for PWMv4

Nicolas Frattaroli (2):
  counter: Add rockchip-pwm-capture driver
  arm64: dts: rockchip: add PWM nodes to RK3576 SoC dtsi

 .../bindings/pwm/rockchip,rk3576-pwm.yaml     | 121 ++++++
 MAINTAINERS                                   |  13 +
 arch/arm64/boot/dts/rockchip/rk3576.dtsi      | 208 ++++++++++
 drivers/counter/Kconfig                       |   7 +
 drivers/counter/Makefile                      |   1 +
 drivers/counter/rockchip-pwm-capture.c        | 379 ++++++++++++++++++
 drivers/mfd/Kconfig                           |  17 +
 drivers/mfd/Makefile                          |   1 +
 drivers/mfd/rockchip-pwm-v4.c                 | 183 +++++++++
 drivers/pwm/Kconfig                           |   2 +
 drivers/pwm/pwm-rockchip.c                    | 378 ++++++++++++++++-
 include/linux/mfd/rockchip-pwm-v4.h           | 129 ++++++
 12 files changed, 1436 insertions(+), 3 deletions(-)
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

Changes in v7:
(YAML)
- Model each channel as a single controller node: the pwm and capture
  child nodes are gone.
- Add "rockchip,pwm-mode" enumerating all six hardware functions and
  defaulting to PWM generation; "#pwm-cells" is tied to the PWM mode
  in the schema.
- Drop the #address-cells and #size-cells properties, reference
  pinctrl-consumer.yaml, describe the hardware only, and move
  rockchip,clk-src after the standard properties. (Sashiko)
(MAINTAINERS)
- Add the legacy pwm-rockchip.yaml to the entry, and add the remaining
  files together with the patches introducing them. (Sashiko)
- Hand maintenance to Damon Ding; Nicolas Frattaroli stays credited as
  co-developer and can add himself back if he wants to continue
  maintaining the driver.
(MFD)
- Register the function selected by "rockchip,pwm-mode" instead of
  populating function child devices; reject modes without a driver
  with -EOPNOTSUPP.
- Select REGMAP_MMIO, as the core uses the regmap MMIO API. (Sashiko)
- Require both enable bits in rockchip_pwm_v4_is_enabled(). (Sashiko)
- Program the clock source through the regmap instead of registering
  a regmap-unaware clock mux over the controller registers, and use
  the selected clock directly. (Sashiko)
- Drop the rockchip_pwm_v4_from_dev() helper; the function drivers use
  dev_get_drvdata() directly. (Sashiko)
(PWM)
- Bind to the "rockchip-pwm-v4-output" MFD cell instead of an OF
  compatible, following the single-node binding rework.
- Select REGMAP, as the driver uses the regmap API. (Sashiko)
- Zero the duty offset when the duty rounds to zero, avoiding offset
  equal to period. (Sashiko)
- Use DIV64_U64_ROUND_UP() for the unit conversions and the disable
  delay, as DIV_ROUND_UP_ULL() truncates its divisor to 32 bits.
  (Sashiko)
- Keep the clock and rate-exclusivity accounting balanced via
  pc->rate_exclusive when firmware left the channel enabled in another
  mode. (Sashiko)
- Compute the disable delay before updating the registers. (Sashiko)
- Read the registers into locals before storing them into the packed
  waveform struct. (Sashiko)
(COUNTER)
- Bind to the PWMv4 core's "rockchip-pwm-v4-capture" MFD cell device
  instead of an OF compatible, following the single-node binding
  rework.
- Push COUNTER_EVENT_CAPTURE instead of COUNTER_EVENT_CHANGE_OF_STATE.
- Drop the adoption of a capture left running by firmware.
- Serialize the enable/disable transitions with a mutex, and clear
  stale interrupt status and set the enabled flag before unmasking the
  capture interrupts. (Sashiko)
- Register the counter with counter_add() and free the interrupt
  before counter_unregister() in remove, so that sysfs, the interrupt
  handler and the counter core are torn down in a safe order.
  (Sashiko)
- Return IRQ_HANDLED once the capture interrupts have been handled;
  other status bits belong to other functions of the channel.
  (Sashiko)
- Set the counter parent device, add a function_read callback, and add
  a watch_validate callback rejecting unsupported watches. (Sashiko)
(DTSI)
- Model each channel as a single controller node: the pwm and capture
  child nodes are gone, and the function is selected by the
  "rockchip,pwm-mode" property of the channel node.

Changes in v8:
(YAML)
- Fix the yamllint commas warning and the example validation error
  reported by Rob's bot on v7: write the required list as a block
  sequence and keep only a single example. (Rob)
- Simplify the "#pwm-cells" constraint to require it only when the
  "rockchip,pwm-mode" property is absent or "pwm", instead of
  forbidding it for the other modes. (Rob)
- Put pinctrl-0 before pinctrl-names to satisfy dt-check-style.
  (Sashiko)
(MFD)
- Select MFD_CORE, as the probe registers the function device through
  the MFD cell helpers. (Sashiko)
- Save the clock source selector written at probe and restore it on
  resume, so the selected clock survives deep suspend on non-PMU
  channels. (Sashiko)
- Drop the redundant dev_err_probe() after platform_get_irq(), which
  already reports the error. (Sashiko)
(PWM)
- Inherit the parent OF node before registering the PWM chip, so
  device tree consumers can resolve the provider. (Sashiko)
- Round sub-tick periods up to the smallest representable period and
  report the rounding to the PWM core. (Sashiko)
- Cap the disable settle wait at 100 ms, so a very low frequency
  cannot stall the PWM subsystem, and avoid truncating the delay on
  32-bit builds. (Sashiko)
- Only report the channel as enabled in continuous mode from
  read_waveform(), and clamp the read back period/duty/offset values
  to a valid waveform. (Sashiko)
- Add the COMMON_CLK dependency, as the driver uses the exclusive rate
  API. (Sashiko)
(COUNTER)
- Quiesce capture before requesting the shared IRQ, and only handle
  interrupts that are actually enabled, so stale firmware state cannot
  raise spurious events. (Sashiko)
- Publish the enabled state before unmasking interrupts, stop the
  channel before clearing the status, synchronize with the handler
  when disabling, and use READ_ONCE()/WRITE_ONCE() for the enabled
  flag accesses that are not covered by the mutex. (Sashiko)
- Deassert the shared interrupt line before freeing the IRQ in
  remove(), and unregister the counter before releasing the clocks.
  (Sashiko)
- Avoid mixing guard() based locking with goto based unwinding.
  (Sashiko)
- Add a platform MODULE_ALIAS so the counter driver can be autoloaded.
  (Sashiko)
(DTSI)
- Move pinctrl-0 before pinctrl-names in the channel nodes, matching
  the property ordering required by dt-check-style.

-- 
2.34.1
