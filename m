Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069857;
	b=AMvL4NAqXq2o8woKbQ6FvWeUZ8g03wsWiE3WrCN7x3JJIFWQqJwyaIW5i+4i4MzFYt2V
	 APVZAf8EV8NnUESQssTke4u7byQJ1iQTvYb4K8KaTRJSky5RaS9eb6uzrbuShdFKIqaUv
	 TMSTvUnt4gyUvVmt8abgDfdcS8TU5Ol3DW9VtnJ5putFCdH3WhD3xHPuZZThwhpWmLqUg
	 nN8nWbaLlt7QK7M+CsRMdMcqHoBdnRQluipSi7Gtt6S4RNjAjde0fmVprqK5ZCEJt0sR3
	 Gu/BhSWFVxSnUC0hzwJzAAMcnZNQ3zAG2sfECkgd4QySUu9sJ0XJcYJTP0N8q9D31UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SQIu/cX2I7+rEDS0eIxqFiLRk6dBv/MqtSYZTOxwyTQ=;
	b=JYX50/+TXCwr2BBZiWIQes8uGGnx9edJKH7s4cqvJiNIsiGcChZBSB5zqz9vF2whfVGn
	 NSkN/IOqY6uPWuv6F2Da8ZroGGzLMdetTW3nYHcd0ooI3yazMCCt99A4hKt2Cz3OIoxgO
	 XqL71vlRrr4sl6OH61grcuDRB2dYsWvOq6I78FsS6o6N6XyRwQzO2+ErQscEwHxsVp/cX
	 d7BsP5b+TaqzR9JroAPj4y3A+p8Ibq7cFjS7AQuzYjGvyIcTbT+SAxGbg2W591ldpG2gH
	 EFW0kKEtdiz20v8+ovIjNZn2gBEvH2CZLgyU7CdsOYPaXKdTje07oHsv9/kcN0r/2rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NE0fK8ee;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CAA6606A32D
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 10:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CAA6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NE0fK8ee
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386d1859e1cso1293378eec.0
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 02:04:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069857; x=1797674657; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQIu/cX2I7+rEDS0eIxqFiLRk6dBv/MqtSYZTOxwyTQ=;
        b=NE0fK8eeGDEaWM/pLB8dL/P2pzdIFQC33aB0iPvFGP0IlQalcj6zNR7iRWdDtn9lFP
         RCaviEElMxjO4q0MOCPegxN8+t3VLVdEAjRDDP0LCtgJZa3V7kflFu8TWwA9FtVJ9fVj
         jLjB0RLdAh/XeEXr4Zgc8Fn6Kc7izlei8aLOBq6IDx2VNs5mESJOZq5oflGumFXvgT8N
         7NCiwR7bXXipLs+VzjYnryel2sdtz+5NSbg4hG+rJCOxScxzQFU+gJj/axShVdljaH1w
         v4Dy4Dfw+nVeE7qo/Q7HA7BsDErWR3LZNsdHgPPw6GzPE7RNVzP8vbXEaKKQUGW4WVtO
         /NYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069857; x=1797674657;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SQIu/cX2I7+rEDS0eIxqFiLRk6dBv/MqtSYZTOxwyTQ=;
        b=m6/ENceOEWBVa6f7ZwvhvPJ3ECKaL0AO6ZY8oFgw4mrBiNm8hI+UlM+BW1GP3gs/OT
         5wlf5VdDXvHPtm+rQ2ViLFj4DdU+FkpChXTM5oUac8zjuJiLxhVqZu0R2wWbAWYM2g4T
         cCoKH2vjx/GETJU5reLV+NrAb0U4TZzS23mnBRV+XK/DumqCDNECusCbMA1axcVjfz8v
         exOZpdy99Mhu4a2vuJK/sL0XXfpCv05AWfmww12TDQCSGImabE8Aty9+KjsMBJY7bR9l
         z7f0z/96xWFwr9Dl5hUElZQm9HyKwLI+1IAVsjpRnc8GXGUffTFvfwIXGrBf+6PY1Xj0
         q8yg==
X-Gm-Message-State: AB4q+uFuD4NRYMyk+WQyXrcy7YoyQASqc/n8hkeYpFV/H2LJ32xqegV7
	Dgv9gu+jiB5nRW92QYwq7V9hIfpqPw9C8ibfjaJtgrgPaXk2WJoQfcEI
X-Gm-Gg: AZFdTZd6A9/OmnG9TpzkpbV9UC/Z/pR7RBB2JdO6M8bWzlir1DKrHf8gpda+GNuCSYI
	pAFCA2mokOoDqlaMiQkTDzMmd732vreaa422JYWSKdmH/zNe+GA2i1FD/jujLD7XMXIj2HH3gQY
	iuWa14Wleo8n51k7mwFS8IIGYyEr06Yz7JzRcDfU5cqmVU3/DDjSNFmGSMJBG++3nt/TOm8lT2A
	9YeDU2AtjTfZ7AybwcrL0/5U0/AHL1FgH93Q7N5wNYTKRQTHRKkDABOFEpP2Z6iSMi6zqHbyxoG
	WtZu5a2CnHFwxpWtFJqUdIWuRD4RTb8J6L9KrFtwGZcy4FdPAP7tbNtxOS6Xix4B1cxKX0Pv1t1
	oYKS34oILqMvyb4KQ97tl54kjthsDmJalQyrbWXz1cu6dnmpk6Qbb3lFEvV/rWlEQZRNY+tm59o
	EOpFM56+ehLd+slyRmWqx/14ul4qIvzOU2O0Nthd6U6lk6TeoO7fHNrxyNCrAna0vH0dIn5HKoM
	psH57aVJSXewj7C8DaLeTelE8xtZiTpSR4++CU+IiVuR+D7srMrk1U5vt4rrE/rr9McN3BJ0M4/
	C7ImcpytaKoCi8+09q0mrAnapV0NxwFFysZ667s8
X-Received: by 2002:a05:7301:da10:b0:386:6685:1492 with SMTP id 5a478bee46e88-389f48c11f5mr1364843eec.12.1797069856587;
        Sat, 12 Dec 2026 02:04:16 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770695csm5513496eec.23.2026.12.12.02.04.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:04:16 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org,
	Kevin Tsai <ktsai@capellamicro.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 2/3] iio: light: cm3232: serialize access to the cached command register
Date: Sat, 12 Dec 2026 10:02:51 +0000
Message-ID: <20261212100252.119056-3-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212100252.119056-1-vineet789thakran@gmail.com>
References: <20261212100252.119056-1-vineet789thakran@gmail.com>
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

The driver keeps a copy of the command register in chip->regs_cmd.
cm3232_write_als_it(), cm3232_suspend() and cm3232_resume() update it
with a read-modify-write followed by an I2C write, and
cm3232_get_lux() and cm3232_read_als_it() derive the integration time
from it, but nothing serializes these paths. The IIO core does not
serialize read_raw() and write_raw(), so concurrent sysfs accesses can
race: two integration time writes can leave regs_cmd out of sync with
the value last written to the device, and a lux read that races with
an integration time write can scale the ALS count of one integration
time by the other. calibscale is updated and used in the same way.

Add a mutex that protects calibscale, regs_cmd, regs_als and the
device register accesses, and take it in read_raw(), write_raw(),
suspend and resume.

Fixes: b84894c7f088 ("iio: Added Capella cm3232 ambient light sensor driver.")
Fixes: 1ec28ce66aa4 ("iio: light: Added PM support for Capella CM3232 ambient light sensor driver.")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/iio/light/cm3232.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/iio/light/cm3232.c b/drivers/iio/light/cm3232.c
index eb4086d0b1fc..740385480229 100644
--- a/drivers/iio/light/cm3232.c
+++ b/drivers/iio/light/cm3232.c
@@ -8,8 +8,10 @@
  * IIO driver for CM3232 (7-bit I2C slave address 0x10).
  */
 
+#include <linux/cleanup.h>
 #include <linux/i2c.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/iio/iio.h>
 #include <linux/iio/sysfs.h>
 #include <linux/init.h>
@@ -67,6 +69,8 @@ static const struct cm3232_als_info cm3232_als_info_default = {
 struct cm3232_chip {
 	struct i2c_client *client;
 	const struct cm3232_als_info *als_info;
+	/* Protects calibscale, regs_cmd, regs_als and the device registers */
+	struct mutex lock;
 	int calibscale;
 	u8 regs_cmd;
 	u16 regs_als;
@@ -237,6 +241,8 @@ static int cm3232_read_raw(struct iio_dev *indio_dev,
 	struct cm3232_chip *chip = iio_priv(indio_dev);
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	switch (mask) {
 	case IIO_CHAN_INFO_PROCESSED:
 		ret = cm3232_get_lux(chip);
@@ -260,6 +266,8 @@ static int cm3232_write_raw(struct iio_dev *indio_dev,
 {
 	struct cm3232_chip *chip = iio_priv(indio_dev);
 
+	guard(mutex)(&chip->lock);
+
 	switch (mask) {
 	case IIO_CHAN_INFO_CALIBSCALE:
 		chip->calibscale = val;
@@ -345,6 +353,10 @@ static int cm3232_probe(struct i2c_client *client)
 	chip->client = client;
 	chip->calibscale = CM3232_CALIBSCALE_DEFAULT;
 
+	ret = devm_mutex_init(&client->dev, &chip->lock);
+	if (ret)
+		return ret;
+
 	indio_dev->channels = cm3232_channels;
 	indio_dev->num_channels = ARRAY_SIZE(cm3232_channels);
 	indio_dev->info = &cm3232_info;
@@ -379,6 +391,8 @@ static int cm3232_suspend(struct device *dev)
 	struct i2c_client *client = chip->client;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	chip->regs_cmd |= CM3232_CMD_ALS_DISABLE;
 	ret = i2c_smbus_write_byte_data(client, CM3232_REG_ADDR_CMD,
 					chip->regs_cmd);
@@ -393,6 +407,8 @@ static int cm3232_resume(struct device *dev)
 	struct i2c_client *client = chip->client;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	chip->regs_cmd &= ~CM3232_CMD_ALS_DISABLE;
 	ret = i2c_smbus_write_byte_data(client, CM3232_REG_ADDR_CMD,
 					chip->regs_cmd | CM3232_CMD_ALS_RESET);
-- 
2.43.0

