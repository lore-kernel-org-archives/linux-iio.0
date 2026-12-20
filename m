Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.195.150.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797806277;
	b=08aQfxqZc6HyQH33bKlKwFFakImsqj9lyMACrsIIw0a6oKyQPGINJdH6ntrk9H1AcpT0
	 JC2egCw+gQ9Cwl/YpMkl7wy+OZF8i58l+5nkpTec04dmLvR6kFQHl8/UnueN1njkKQ13d
	 eeffNiFnfKHr6cS7+tsVJ23uyrHfsqpkw7F+sABM1esk0kD320RiXJYob7V+6T+vxbuPQ
	 tTT9NfT4OnB+vG5dov6//THDBA/kjMQXi+SOQK0g6qBKedVT3xTA5ZUERRhvtpMyoPjjP
	 635pYrNfoxBU2yESfDNjKd3wjkw4cQOE/xuRJ29CL27IAG8h0YRdls+BEZ5TIbOMugA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797806277;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=oXjcEjjubA5I98LPGkJlxTaPRe2FvMiUnp6EGnjk79U=;
	b=Y0w8lT2lNCkOcbz+EghW3bfhvfIsb6Au1CPt2JhfpK2neKGUJwzxzfqmbdKLpRPGCRFd
	 KLJp2gbpHAYqsgYu8Q8Ct4998ZX7ARIZXImZlWmv3p8xpvqyiOOoTb4C6EZJv8wfuY8QP
	 mCUuXedsq8P7Ft6eBNg/HcC1/HupJsJm721kGSFfMmWLmdEznH8aWTHTYMtWI17PWoJeM
	 QeJCoIgcPzX576WY+e6d5mlancf/B74tZwOQpIkvDF4CEJQVMoFhfU449jVViNPWT7l3R
	 DpWko8ly1uFv01Y7KhWVjLD07eLdsbPUNquoaemfCP3+quagYjjtsAY72BwxFGW3zMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tuxtab.com;
	spf=pass smtp.mailfrom=tuxtab.com;
	dkim=pass header.d=tuxtab.com header.i=@tuxtab.com header.a=rsa-sha256 header.s=2016050301 header.b=UPzmf1QM;
	arc=none smtp.remote-ip=51.195.150.36
Received: from mx.pscan.uk (mx.pscan.uk [51.195.150.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C39AA606A332;
	Sun, 20 Dec 2026 22:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C39AA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=tuxtab.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxtab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=tuxtab.com header.i=@tuxtab.com header.a=rsa-sha256 header.s=2016050301 header.b=UPzmf1QM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=tuxtab.com;
	s=2016050301; h=Content-Transfer-Encoding:MIME-Version:Message-Id:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=oXjcEjjubA5I98LPGkJlxTaPRe2FvMiUnp6EGnjk79U=; b=UPzmf1QMxt3v6FF8CC1PkZWp7v
	KIFf3c17qxQX9NOgh0zjq5RGb2gPx2RBGSbVL/K5JEx6lRZrR/8tBX3zmh6ds5SeExNjF0x9ZMHCC
	0xgo69G7FO+mZc4UZcYN41tejHV8r/01WN1MNrzRiVog2tC2aWWxb2KD0QyNjcFeGM4w=;
Received: from [2a00:23c8:5aa4:901::1f6] (helo=desktop.lan)
	by mx.pscan.uk with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3 (FreeBSD))
	(envelope-from <dieselnutjob@tuxtab.com>)
	id 1xfPXD-000000008ed-1keJ;
	Sun, 20 Dec 2026 22:37:43 +0000
From: Philip <dieselnutjob@tuxtab.com>
To: Andy Shevchenko <andy@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Airlie <airlied@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Jagan Teki <jagan@edgeble.ai>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Rob Herring <robh@kernel.org>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>
Cc: devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH RESEND 0/7] Add support for the Higole F8R tablet
Date: Sun, 20 Dec 2026 22:37:13 +0000
Message-Id: <20261220223720.483103-1-dieselnutjob@tuxtab.com>
X-Mailer: git-send-email 2.25.1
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

Resending to include the mailing lists, which the first posting
missed. The only change is the name in the maintainers entry of the
new MEMSIC binding (patch 5).

This series adds support for the Higole F8R, an 8" ruggedised tablet
based on the Rockchip RK3566 with an RK817 PMIC.

I have no affiliation with Higole; this is a retail unit I own. The
device tree was reconstructed from the vendor firmware's device tree,
as no schematics or datasheets are available to me. The tablet is
sealed and waterproof, so I have not opened it to read part markings.

The series touches three subsystems:

  1     vendor prefix                              (DT)
  2-4   panel binding, driver change, panel entry  (DRM panel)
  5     MXC4005/MXC6655 accelerometer binding       (IIO)
  6-7   board binding and device tree               (Rockchip)

Patch 2 needs patch 1, and patch 7 needs patches 1, 2, 5 and 6 to pass
dtbs_check. Patches 3 and 4 build on their own.

Panel:
The display is an 800x1280 MIPI-DSI panel built around a Jadard JD9365
(it reads back ID 0x93 0x65 0x04); the module maker is unknown. Its
configuration is in OTP, so the init sequence only wakes it up, as the
vendor kernel does. On this board the panel ignores DCS commands sent
from prepare(), while the DSI host is in command mode with the clock
lane in LP-11; the same commands take effect once the host is sending
video. Patch 3 therefore adds an init_in_enable flag to the
jd9365da-h3 driver so that a panel can get its init sequence from
enable(). For the other panels in the driver the flag is clear,
prepare() is unchanged and the new enable() returns 0 immediately. I
could only test this on the F8R.

Accelerometer:
The MXC4005 and MXC6655 are listed in trivial-devices.yaml, which does
not allow mount-matrix; the F8R needs it because the sensor's x axis is
reversed. Patch 5 moves both parts to a binding of their own. The only
other in-tree user (px30-pp1516) still passes dtbs_check.

USB hubs:
The two on-board Terminus FE1.1 hubs are described as usb1a40,0101
nodes with their reset lines and power switches, so
CONFIG_USB_ONBOARD_DEV is needed for them, and for the GNSS receiver
behind one of them, to come up.

Testing:
Tested on v7.4-rc7 with Debian 13 and Phosh:
 - display, backlight, touchscreen, rotation from the accelerometer
 - Wi-Fi (rtw88_8723bs, with rtw88/rtw8723b_fw.bin from linux-firmware)
   and Bluetooth, including A2DP audio played through the internal
   speakers
 - eMMC, battery and charger reporting
 - USB3 host with an RTL8153 Ethernet adapter, both on-board USB hubs,
   and the GNSS receiver (NMEA output on its CH340 serial port)

Not tested with this kernel: headphone jack and microphone, microSD
slot, volume buttons, suspend, and USB host mode on the OTG port (its
VBUS switch is described but deliberately not wired to the PHY, see
the comment in the dts).

Known issue: the USB3 port now and then drops a SuperSpeed device and
re-enumerates it. The dwc3 quirks taken from the vendor kernel make
this rarer but do not eliminate it.

Not described, for lack of bindings or because the part does not
respond: the cameras (gc5035, gc02m2/gc02f0), the fingerprint sensor,
the NFC controller and the 4G modem.

Checks: dt_binding_check, dtbs_check with W=1 (also on the
px30-pp1516 boards), checkpatch --strict, and a W=1 build of every
commit on its own.

This series was prepared with the help of an AI coding assistant
(Claude, in Claude Code). Under my direction it reconstructed the
device tree from the vendor tree, wrote the driver change, the panel
entry and the bindings, ran the checks above, and drafted the commit
messages and this letter. I ran all the tests on the hardware myself,
reviewed every patch, and take responsibility for the series.

Philip (7):
  dt-bindings: vendor-prefixes: Add Higole
  dt-bindings: display: panel: jadard,jd9365da-h3: Add Higole F8R panel
  drm/panel: jadard-jd9365da-h3: Allow sending the init sequence from
    enable()
  drm/panel: jadard-jd9365da-h3: Add Higole F8R panel
  dt-bindings: iio: accel: Add MEMSIC MXC4005 and MXC6655
  dt-bindings: arm: rockchip: Add Higole F8R
  arm64: dts: rockchip: Add Higole F8R tablet

 .../devicetree/bindings/arm/rockchip.yaml     |   5 +
 .../display/panel/jadard,jd9365da-h3.yaml     |   2 +
 .../bindings/iio/accel/memsic,mxc4005.yaml    |  56 ++
 .../devicetree/bindings/trivial-devices.yaml  |   4 -
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 arch/arm64/boot/dts/rockchip/Makefile         |   1 +
 .../boot/dts/rockchip/rk3566-higole-f8r.dts   | 878 ++++++++++++++++++
 .../gpu/drm/panel/panel-jadard-jd9365da-h3.c  |  71 +-
 8 files changed, 1011 insertions(+), 8 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/iio/accel/memsic,mxc4005.yaml
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3566-higole-f8r.dts


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.25.1

