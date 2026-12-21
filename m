Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873868;
	b=gZ5CDQ+g7FfWDPELVidI/5AfdBsVY7AIxrg0ZQKApwEq7VjyXrys5sQ26wlFVifQEGbn
	 K7tI1LIsqFU4UZK5zj05iQE7/TkE8pVq3/R+aZCP+OmhUbKhTfDL3L8uQrFvaOToHj03t
	 IivDueHd52Euh+6CbrGTEol79wavi8amcJU5ERQuqVYFhV+6Uk9+KV7pG94A4HRnSKmH1
	 NPABkqxeE7Elbx81JTl117WneE3jw396/+039CxQq3A5SRO/+6pYCTZadBCA7MkdYSkgy
	 UV8MUjXaVKF5jZOd6NaApOA5EpvvmufwrLPCSzej5fbmHR2fm4xnOXhd+8grpNBm3mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NIZzTcDdPiK4tsNwchWga67ylSOIo511xp0INQnQVsc=;
	b=uCN0NFAlHFoNwgYfBw0F/3XakyLBg162kyxgj5zc6LOmF06oOeOWiPh8/x0Q94eRBbBX
	 FzV/G/kWsqu4mAV4GwPFMRwmLgU9SHxfys6usI71hmsxtxX1d2c7jmeZ/TdWk78hhKRO9
	 apBIW4tM5EZpTmtqjnemUPnNPqNBBbTqTsMsV8sOdmg5YL3ldZQfnugHhx/O03dRabSx0
	 VTg9UDZKbcCXdbzZAkukocv2F0gjp382yjL3fpG27TNt2pO5a2RkVSjn+nlvUUTH56t+2
	 3beBXdEcVEL15F1F0Xu8kWnW/dbZMtB9aP4UJNlExtdHWLeRGQ78EtR/CCNKOkOG7aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0n+yMAtF;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 858EA6086820
	for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 17:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 858EA6086820
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0n+yMAtF
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so3930312a12.0
        for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 09:24:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797873868; x=1798478668; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NIZzTcDdPiK4tsNwchWga67ylSOIo511xp0INQnQVsc=;
        b=0n+yMAtF6xB3KMhv3kAszEl3WDK0sFfuc6/MLPcKUoEjn5jqBLvBGAjqKuOIpX5Rw9
         rQG5LFHIPCmeQQBuBOwS0syonuy1AG9IoD9V2IW+MXFi7cCVz5IpSbPXiG6nIYp99og0
         vcsVgZOpjWJ+GYUYIkPqTFMhEgR2PxGIWBELW/B0UviiJYA+sp01UuB049xcDlVC7kYq
         QIPDjAQTEiqbots9UFDgh+EbeqP+ZPQWZakZp7s3oePMQEbcC7P/NRZ1VNHsgi7DbBlc
         W+662EvVB4RdRvYawYUN0a++gEOlQFMwByRwO95CoPwFuDmtMZluS7DBQXhIi6USONf+
         9K7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873868; x=1798478668;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NIZzTcDdPiK4tsNwchWga67ylSOIo511xp0INQnQVsc=;
        b=vAZ6fIwfUUxoI1QUll4J2lIykNLfzjLRZ7e38rCt9fvURggoiufgBPFYZgHC5IBFtz
         GzPYr+xCIPMAIXI3K4KlQW57beQiahax3jsITuqkyjK6mIWsGUY7eBG2Go8OWkXG3qeG
         cH/wLm3Iqp7QviXWYZnZUYvqUS6VAY26879xn31IDtInNAay8b4FOvuwxPAQiFwvYU70
         XtZljDOgak1H/T1yK0PWZXCVokSFUvPgGgNMxe5U0eMKSa854w7EjueEK/rJhA7XFQcT
         J5yuhc5t4ElVrqgrwuBYBPfz717rtNWx1J6YzzFDJWMQLidXLIAbZxfOvfc+wWFt2Y0r
         ln4A==
X-Forwarded-Encrypted: i=1; AL+hErHILj1uSK5bjjb7A8bMWN5k3cK7IqnfrrKjhYPKiUV+UW6gcgpxhAuHG9UczmUMZMRKyRrzDFoEbFc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgIyE8rRtVVoCTM4DWhMATwLRWi6VvvuxNBa2GD4Vr4CE0LJN/
	BSp1zLp1Ce7UG4+TIjndLzaRJn00Kb1G9FflWwo++g9bnpUw/vFWsUKq
X-Gm-Gg: AZFdTZf/XvxrhFcEjFgqczm2GB4ARzTRy3xRhjD22nHREJNsma9bD5/y1t8HsWoUCOL
	6fjEzJRxmY283cO2faTitUEvnhl4UeBNc1CtapbW9PLXOdumWQgdkt+lCFYmZ8KhfBmejjK7zvX
	hvNb9olhZDsFIGBcEqINs4ltWP5X/ohfYvqLjObdJtVAYhpS1WImYUJ/Njx8qkNdam7wGQEXNqC
	bh9Rv3IvswVNsOgsIR76iFgy9cwrkDgDuDK45cNA10U2FNiM6F9ZSROWu6xknK8ifnxJQa/dKXT
	xp65KaoTfS7K4BSOJv1lbyw8qM59JQXITsD91hw8hFEWnE30o2EhTbOk/t8bwG/GQLdXQ0/92a3
	0uDIMema6bxdWCcZ2quFlUS5+m/0AA+g2toovnhy8F3/j6XLMpJcwX/7W6zhuOCV0yeVxkx1Xy8
	IJlFxn35id3LoG3ikVOkZ1cP5MZp/fuT9Q4WyX31MFn6M0XJxWISICBRRJzFGZ7r/8PFPXt3dp4
	0LSVc3dCf9hfEbhV7NqP4ZgHLHSxD1yiq2kP6YvI0IYwyCo/y7ccklYIpVsm9T4CffE5spfvUsf
	qHL4PE4PnKtDv7GwYcLC52orrhSNdSZL5YCuC4GSW9Ixzy4lODk5SAgZDqF/hpZw9hSoQmYBvuD
	ejxUnKeUozQckB0I=
X-Received: by 2002:a05:6a21:8210:b0:42a:1a1e:7c98 with SMTP id adf61e73a8af0-42cb67a2b32mr6627805637.34.1797873867643;
        Mon, 21 Dec 2026 09:24:27 -0800 (PST)
Received: from localhost.localdomain ([182.8.41.239])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce434e9e5ecsm2516541a12.26.2026.12.21.09.24.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 09:24:27 -0800 (PST)
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Igor Korotin <igor.korotin@linux.dev>,
	Danilo Krummrich <dakr@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Mark Brown <broonie@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Markus Probst <markus.probst@posteo.de>,
	Bruce Robertson <brucer42@gmail.com>,
	Shuai Liu <847807867@qq.com>,
	linux-iio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v9 4/4] iio: position: add Rust driver for ams AS5600
Date: Tue, 22 Dec 2026 00:23:57 +0700
Message-ID: <20261221172358.4635-5-muchamadcoirulanwar@gmail.com>
X-Mailer: git-send-email 2.50.0
In-Reply-To: <20261221172358.4635-1-muchamadcoirulanwar@gmail.com>
References: <20261221172358.4635-1-muchamadcoirulanwar@gmail.com>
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

Add a Rust driver for the ams AS5600 12-bit magnetic rotary position
sensor and add its driver entry to MAINTAINERS.

Expose the raw angle and scale through the IIO sysfs interface in direct
mode, allowing modular IIO builds. Read the status register before each
angle sample and return ENODATA when the magnet-detected bit is clear.
Serialize the status and angle transaction sequence with a mutex and
propagate I2C transport errors directly to userspace.

Capture a bound I2C client reference during probe and store it in the
IIO private data. The registered IIO device carries the same bound
lifetime, keeping the client valid throughout read_raw callbacks.

The AS5600 stores the raw angle with the high byte at register 0x0c.
Use the byte-swapped SMBus word helper, mask the result to 12 bits, and
compute the nano-precision scale from PI shifted by the 12-bit scale
factor.

Add usize bit and mask helpers for constructing the IIO channel
information mask.

Suggested-by: Shuai Liu <847807867@qq.com>
Co-developed-by: Igor Korotin <igor.korotin@linux.dev>
Signed-off-by: Igor Korotin <igor.korotin@linux.dev>
Signed-off-by: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
---
 MAINTAINERS                    |   1 +
 drivers/iio/position/Kconfig   |  11 ++
 drivers/iio/position/Makefile  |   1 +
 drivers/iio/position/as5600.rs | 201 +++++++++++++++++++++++++++++++++
 rust/kernel/bits.rs            |  29 +++++
 5 files changed, 243 insertions(+)
 create mode 100644 drivers/iio/position/as5600.rs

diff --git a/MAINTAINERS b/MAINTAINERS
index 3626179b7bb0..62c6188709e8 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12975,6 +12975,7 @@ F:	drivers/iio/multiplexer/iio-mux.c
 IIO RUST SUPPORT
 M:	Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
 S:	Maintained
+F:	drivers/iio/*/*.rs
 F:	rust/helpers/iio.c
 F:	rust/kernel/iio.rs
 
diff --git a/drivers/iio/position/Kconfig b/drivers/iio/position/Kconfig
index 1576a6380b53..dedddb540448 100644
--- a/drivers/iio/position/Kconfig
+++ b/drivers/iio/position/Kconfig
@@ -6,6 +6,17 @@
 
 menu "Linear and angular position sensors"
 
+config AS5600
+	tristate "ams AS5600 12-bit magnetic rotary position sensor"
+	depends on I2C=y && RUST
+	help
+	  Say Y here to build support for the ams AS5600 12-bit
+	  contactless magnetic rotary position sensor with I2C
+	  interface.
+
+	  To compile this driver as a module, choose M here: the
+	  module will be called as5600.
+
 config IQS624_POS
 	tristate "Azoteq IQS624/625 angular position sensors"
 	depends on MFD_IQS62X || COMPILE_TEST
diff --git a/drivers/iio/position/Makefile b/drivers/iio/position/Makefile
index d70902f2979d..2d26f6d6ace3 100644
--- a/drivers/iio/position/Makefile
+++ b/drivers/iio/position/Makefile
@@ -4,5 +4,6 @@
 
 # When adding new entries keep the list in alphabetical order
 
+obj-$(CONFIG_AS5600) += as5600.o
 obj-$(CONFIG_HID_SENSOR_CUSTOM_INTEL_HINGE) += hid-sensor-custom-intel-hinge.o
 obj-$(CONFIG_IQS624_POS)	+= iqs624-pos.o
diff --git a/drivers/iio/position/as5600.rs b/drivers/iio/position/as5600.rs
new file mode 100644
index 000000000000..37767da85e06
--- /dev/null
+++ b/drivers/iio/position/as5600.rs
@@ -0,0 +1,201 @@
+// SPDX-License-Identifier: GPL-2.0-only
+// Copyright (C) 2026 Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
+//! ams AS5600 12-bit magnetic rotary position sensor driver.
+//!
+//! Exposes `in_angl_raw` and `in_angl_scale` through the IIO sysfs interface
+//! in `INDIO_DIRECT_MODE`.
+//!
+//! Datasheet: AS5600, document DS000365.
+
+use kernel::{
+    bindings::{
+        iio_chan_info_enum_IIO_CHAN_INFO_RAW,
+        iio_chan_info_enum_IIO_CHAN_INFO_SCALE,
+        iio_chan_spec,
+        iio_chan_type_IIO_ANGL,
+        INDIO_DIRECT_MODE, //
+    },
+    bits::{
+        bit_u8,
+        bit_usize,
+        genmask_u16, //
+    },
+    device::{
+        Bound,
+        Core, //
+    },
+    i2c::{
+        DeviceId,
+        Driver,
+        I2cClient,
+        IdTable, //
+    },
+    i2c_device_table,
+    iio::{
+        Device,
+        IioChanInfo,
+        IioDriver,
+        IioVal,
+        Registered, //
+    },
+    io::Io,
+    module_i2c_driver,
+    of,
+    of_device_table,
+    prelude::*,
+    sync::{
+        new_mutex,
+        Mutex, //
+    }, //
+};
+
+const AS5600_REG_STATUS: u8 = 0x0B;
+const AS5600_REG_RAW_ANGLE_H: u8 = 0x0C;
+
+const AS5600_STATUS_MD: u8 = bit_u8(5);
+const AS5600_RAW_ANGLE_BITS: u32 = 12;
+const AS5600_RAW_ANGLE_MASK: u16 = genmask_u16(0..=(AS5600_RAW_ANGLE_BITS - 1));
+
+// Scale factor: radians per LSB = 2 * pi / 4096 = pi / 2048.
+// PI scaled by 10^9 (nano precision), shifted right
+// by log2(2048).
+const AS5600_PI_NANO: u32 = 3_141_592_654;
+const AS5600_SCALE_SHIFT: u32 = AS5600_RAW_ANGLE_BITS - 1; // log2(2048)
+const AS5600_SCALE_NANO: i32 =
+    ((AS5600_PI_NANO + (1 << (AS5600_SCALE_SHIFT - 1))) >> AS5600_SCALE_SHIFT) as i32;
+
+module_i2c_driver! {
+    type: As5600,
+    name: "as5600",
+    authors: ["Muchamad Coirul Anwar"],
+    description: "ams AS5600 12-bit magnetic rotary position sensor",
+    license: "GPL",
+}
+
+i2c_device_table!(
+    I2C_TABLE,
+    <As5600 as Driver>::IdInfo,
+    [(DeviceId::new(c"as5600"), ())]
+);
+
+of_device_table!(
+    OF_TABLE,
+    <As5600 as Driver>::IdInfo,
+    [(of::DeviceId::new(c"ams,as5600"), ())]
+);
+
+struct As5600Channels([iio_chan_spec; 1]);
+
+// SAFETY: `iio_chan_spec` is a plain C struct with no interior mutability.
+// All pointer fields (`event_spec`, `ext_info`, `extend_name`, etc.) are
+// NULL - set via `zeroed()` and never reassigned - so no shared mutable
+// state exists behind them. The static is a compile-time constant with no
+// `&mut` access path, making concurrent shared access safe.
+unsafe impl Sync for As5600Channels {}
+
+static AS5600_CHANNELS: As5600Channels = As5600Channels({
+    let mut chan: iio_chan_spec = pin_init::zeroed();
+    chan.type_ = iio_chan_type_IIO_ANGL;
+    chan.info_mask_separate = bit_usize(iio_chan_info_enum_IIO_CHAN_INFO_RAW)
+        | bit_usize(iio_chan_info_enum_IIO_CHAN_INFO_SCALE);
+    [chan]
+});
+
+#[pin_data]
+struct As5600Priv<'a> {
+    client: &'a I2cClient<Bound>,
+    #[pin]
+    io_lock: Mutex<()>,
+}
+
+// SAFETY: AS5600_CHANNELS contains one valid, immutable IIO_ANGL channel
+// exposing only RAW and SCALE. It has no event or extension callbacks,
+// and all optional pointer fields are null.
+unsafe impl IioDriver for As5600Priv<'_> {
+    fn read_raw(&self, _chan: *const iio_chan_spec, info: IioChanInfo) -> Result<IioVal> {
+        match info {
+            IioChanInfo::Raw => {
+                let _guard = self.io_lock.lock();
+                let client = self.client;
+
+                let io = client.smbus_io();
+                // Read status register to verify magnet presence before
+                // reading the angle.
+                let status = io.try_read8(usize::from(AS5600_REG_STATUS))?;
+
+                if (status & AS5600_STATUS_MD) == 0 {
+                    return Err(ENODATA);
+                }
+
+                // Word read at register 0x0C returns big-endian data.
+                // smbus_read_word_swapped() handles the byte swap.
+                let raw = client.smbus_read_word_swapped(AS5600_REG_RAW_ANGLE_H)?;
+                let angle = raw & AS5600_RAW_ANGLE_MASK;
+                Ok(IioVal::Int(i32::from(angle)))
+            }
+
+            IioChanInfo::Scale => Ok(IioVal::IntPlusNano(0, AS5600_SCALE_NANO)),
+        }
+    }
+
+    fn channels(&self) -> &'static [iio_chan_spec] {
+        &AS5600_CHANNELS.0
+    }
+}
+
+struct As5600;
+
+#[pin_data]
+struct As5600Data<'bound> {
+    _iio_dev: Device<'bound, As5600Priv<'bound>, Registered>,
+}
+
+impl Driver for As5600 {
+    type IdInfo = ();
+    type Data<'bound> = As5600Data<'bound>;
+
+    const I2C_ID_TABLE: Option<IdTable<Self::IdInfo>> = Some(&I2C_TABLE);
+    const OF_ID_TABLE: Option<of::IdTable<Self::IdInfo>> = Some(&OF_TABLE);
+
+    // `try_pin_init!` returns a concrete anonymous type that may expose more
+    // bounds than the trait signature declares (e.g. auto-traits like `Send`).
+    // This refinement of the RPITIT return type is intentional.
+    #[allow(refining_impl_trait)]
+    fn probe<'bound>(
+        dev: &'bound I2cClient<Core<'_>>,
+        _id_info: Option<&'bound Self::IdInfo>,
+    ) -> impl PinInit<Self::Data<'bound>, Error> + 'bound {
+        try_pin_init!(As5600Data {
+            _iio_dev: {
+                // Deref coercion: I2cClient<Core<'_>> -> I2cClient<Bound>.
+                let client: &'bound I2cClient<Bound> = dev;
+
+                let priv_init = pin_init!(As5600Priv {
+                    client,
+                    io_lock <- new_mutex!(()),
+                });
+
+                let unregistered =
+                    Device::build_device(dev.as_ref(), c"as5600", INDIO_DIRECT_MODE, priv_init)?;
+
+                // SAFETY:
+                // - The returned `Device` is stored directly inside `As5600Data<'bound>`,
+                //   which `i2c::Adapter` owns via `set_drvdata()` and drops in
+                //   `post_unbind_rust` (both on unbind and on post-probe failure in
+                //   `really_probe()`); it is never leaked or exposed to safe callers.
+                // - Dropping `As5600Data<'bound>` runs `iio_device_unregister()` before
+                //   destroying `As5600Priv<'bound>` and before `'bound` ends (`dev->driver`
+                //   and `i2c_client` remain valid until after `post_unbind_rust`;
+                //   `As5600Priv` uses no bus-managed devres resources torn down by
+                //   `i2c_device_remove()`).
+                // - `LocalModule` is this module (`as5600`), which defines `As5600Priv`,
+                //   `AS5600_CHANNELS`, and `c"as5600"`; `module_i2c_driver!` unregisters
+                //   the I2C driver (unbinding all devices) before module unload.
+                // - Nothing else holds a raw pointer to unregister or free this `iio_dev`.
+                unsafe {
+                    unregistered.register(kernel::module::this_module::<crate::LocalModule>())?
+                }
+            }
+        })
+    }
+}
diff --git a/rust/kernel/bits.rs b/rust/kernel/bits.rs
index 2daead125626..a6537a668dd6 100644
--- a/rust/kernel/bits.rs
+++ b/rust/kernel/bits.rs
@@ -41,6 +41,7 @@ pub const fn [<bit_ $ty>](n: u32) -> $ty {
 impl_bit_fn!(u32);
 impl_bit_fn!(u16);
 impl_bit_fn!(u8);
+impl_bit_fn!(usize);
 
 macro_rules! impl_genmask_fn {
     (
@@ -203,3 +204,31 @@ pub const fn [<genmask_ $ty>](range: RangeInclusive<u32>) -> $ty {
     /// assert_eq!(genmask_u8(0..=7), u8::MAX);
     /// ```
 );
+
+impl_genmask_fn!(
+    usize,
+    /// # Examples
+    ///
+    /// ```
+    /// # #![expect(clippy::reversed_empty_ranges)]
+    /// # use kernel::bits::genmask_checked_usize;
+    /// assert_eq!(genmask_checked_usize(0..=0), Some(0b1));
+    /// assert_eq!(genmask_checked_usize(0..=3), Some(0b1111));
+    /// assert_eq!(genmask_checked_usize(1..=3), Some(0b1110));
+    ///
+    /// // `200` is out of the supported bit range on all platforms.
+    /// assert_eq!(genmask_checked_usize(0..=200), None);
+    ///
+    /// // Invalid range where the start is bigger than the end.
+    /// assert_eq!(genmask_checked_usize(5..=2), None);
+    /// ```
+    ,
+    /// # Examples
+    ///
+    /// ```
+    /// # use kernel::bits::genmask_usize;
+    /// assert_eq!(genmask_usize(0..=0), 0b1);
+    /// assert_eq!(genmask_usize(0..=3), 0b1111);
+    /// assert_eq!(genmask_usize(1..=3), 0b1110);
+    /// ```
+);
-- 
2.50.0

