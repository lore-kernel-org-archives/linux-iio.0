Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961491;
	b=WMCeYvv1BHiTCfh+dCWEX9gev6dw/1AK9MjIOgh3XGl57JMqJJPgTZyGM2wxkYLeeKPw
	 fM6iiGpeidqehAzvP6mFyZ5XsMGQ2ulES8eZ2ps2XKdP/gLOh+QFA6ksoI1FbP4RpgEzu
	 l5P7oGq++YIr2LeHHupKJt8kCqBrZCpaBeSJRdfMdChqtV24UnlzG9EutTfeY/JYApUZA
	 Wc4wAxhxwFSDD01w7jmWifPsWqcFUd9K6OVaBUlfF76obbBSgwbnMy9cWI62cmaTrVhZV
	 joaxsbBdahNYmm5JTWc6wdLZan564uRFxNsJIywz0mO33/quxkPUEuiyB1Ggxy0B3Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=IDMLoslkFPMQ0Gc5HPdWYBspntPB0UMpKUSaBdGlOUk=;
	b=YPROxWK/l2+mfpKlTnsdWLYhcy1gixUdEZoCiiu3Ocwmzl8ySATzkWNNyvlH79YiZfw/
	 9UwEzSTBUJssHj/GH+jUNbQ/MIWPr+ZqPF5R+R/Qe8egN8ER0Q49GFx5a692Jn2Y18i6V
	 MP+p4qnVzW3aAxq/5RHwb6gcBohw8l/Uy2fk6UM0pYyUemP3yvxlygLB5LhhoyHcvDODP
	 7rRu666GCxz4M2VaMRp9F2pIiFSAt+Vug9AQYl9SHem47hAzdRAFv8ORh+EmALxPP2LvX
	 Ag/oUKKJdMSgB6g59JgE//ryTOtfX+5Jf/fDmS+arj1c7X6utpJWw/OB84/FNoaT42w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qu89047N;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECEE2606A31A
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 17:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECEE2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qu89047N
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3869f03af6aso1143449eec.1
        for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 09:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961490; x=1798566290; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IDMLoslkFPMQ0Gc5HPdWYBspntPB0UMpKUSaBdGlOUk=;
        b=Qu89047NztQMeE4hCEQ9ukNuCKJ6+C3QtI/KCtF3wlra+QRNL/7Ls7YRZy4gCuje8r
         jyow6rD6TOrXh0+1IogCiP4/p+Y1M4VkMQM//YXGxWTM7UjkvSAvx4QUDehI1toCwdUp
         r6Vm7X6LWqISrK+PchfiupzxwUwJGsiElF0CrLarCOEYtpIK2Dm9LMnQrWoXnMZqdxKV
         /XaqVr/uNynagY2K5XJT9jvquI26sZHjHzUj0b9ChKgehTa4GrhvApNnhcOgAJBb2wf1
         gPZD3kHI3xb/jNPwWQf59RaMT6F6X0H6JsGujxORhgAxX+ohPQ18+dAkOipleTYM5Ak7
         0x+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961490; x=1798566290;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=IDMLoslkFPMQ0Gc5HPdWYBspntPB0UMpKUSaBdGlOUk=;
        b=DHSUfR6tZPAIf85WOdLv0BxU9fJl23nGW7kH600LIkTNs5YYXmA/AH8Tl7xdRPHg/D
         QrKXKWn3z4cy/E66mJoZbdICje/EZBi7Tc+Jc5DezRvvBR+cxZzLnenh0ihCxWNckVpL
         TSUbwelgfzBMDzYdbp8pjqKQi4teHJQxqDjUzZ/Pc6KhrQr03MbC9a7BvKFFNuf8ruoC
         IdBvxc5QYDTVlvCMJXgclPloP8VmJEbNyaRpwRL9unFq6FZS5I0OcHpXnXbMfLho+Hbd
         WqmoruMICy07m4v0gcO1h1KcCCPRd47eSrdZfG89cuonK0zBsExhe+5xgX7meerzhZHK
         E9Bw==
X-Gm-Message-State: AB4q+uGNUyhtWuNQVX/PRrdxCa1aIssV6s6wFcHXq8rP/vF5MJor+tTo
	G56bHvRvkIgT4DF3Y2JSILJb4jaa2+++ODksr3lMN+q6IZSG0tSPlTSC
X-Gm-Gg: AZFdTZf8o39PDkhckMMj1evJK+fnSPWFODz84CpQahUpUyYZjZCMlaTqhHcM8HSnciL
	uvMDhB2hf8xH/S/9x+mW6uD5+e4A/wYDvG9LHZaCQY9PEQSZNiFUzhuFklMvCFmsj7808W8i5Cu
	W7qEh9QzRr3jpYqT5jN7xPUIrehgyMpj5uJOtGSru2ufKAgKUck86h9+Zr/vSSrK2xvniUsznaw
	y5fSDbrFDhqcFxGc4wi6HO4G4EGcBei/6CEWtcXchhJ6ihekHeFW6d7FkIpzn2TGpIEr3ytUVxk
	tBzNlBhJHHdGUs7J74vvPMwFEW7zeHkVuHFbfbJDYEsGU/nP+nLuDFqIHeDwsoaYNL+4dUP6c9M
	1WItLeqk6JEw2Szfwj9/m5/fgrGqwyoYbfvIqGJvdx8UAk8+h7ejZrvgMmUS6GbynqVAWHV85/c
	49TOuROddqTAeq/ijZgy0LNEPIpJWC8w7dGrKKlN+loIK34VZlH9L+16EdHPSXG+EL8UrVZS3Kj
	JAKfak2MUVRqK4rDPUzEG0/hgPYFrWhfg1524e3h7UVOfDZACRYzgPEzSZXxYUSrUcKKn3xcAZE
	MgczfEAfgwNIT+Pdf1kuQcVEDbHJy+eFwsUijidN1RIgw3CrnyGHr+U4ue0m8wvKf5pWeslNxaZ
	TAQJTnSG2WNWxwdbYeaGOMqkY2cgiKutl7g==
X-Received: by 2002:a05:7301:22a8:b0:381:761b:f335 with SMTP id 5a478bee46e88-38b278dc188mr4106684eec.6.1797961489849;
        Tue, 22 Dec 2026 09:44:49 -0800 (PST)
Received: from [127.0.1.1] ([2405:201:201e:8863:a2d7:b784:59ee:593f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm43946043eec.24.2026.12.22.09.44.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:44:49 -0800 (PST)
From: Viral Patel <viral8854@gmail.com>
Date: Tue, 22 Dec 2026 23:14:41 +0530
Subject: [PATCH v2] iio: magnetometer: tle493d: Enforce power-cycle time
 after enabling vdd
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-tle493d-vdd-delay-v2-1-a21353a6c6b7@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAi3KmsC/32NTQ6CMBBGr0Jm7RimoFJX3sOwqHQKk/BjWtJIS
 O9u5QAu30u+9+0Q2AsHuBc7eI4SZJkzqFMB3WDmnlFsZlClupJSCteRa11ZjNai5dFsWBtdN+W
 rcg0R5N3bs5PP0Xy2mQcJ6+K34yLSz/6rRUJC7S5OG6rcjc2jn4yM526ZoE0pfQF+LTqvsgAAA
 A==
To: Viral Patel <viral8854@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797961487; l=2551;
 i=viral8854@gmail.com; s=20261014; h=from:subject:message-id;
 bh=9i+Y6xnqMhjShIQ+qvVjl0wiZLedOGWy53O23SFffrA=;
 b=v83aJxU1ZleZzVjR9+SSZ0uGrgm08oVegx7YT6wVT5UHseMVUfs9xyL6rZ2K6Sx/9JmFxpabp
 QGVTmHrRQrpCw/QZYEcbmnn3votPDDynK1n7vl8a9WjVaK3wkWcV6Yw
X-Developer-Key: i=viral8854@gmail.com; a=ed25519;
 pk=UC+UDB53t70pTK4wncXf3tfh0hsYMCqpxYnTaKX3MYA=

The datasheet specifies a power-cycle time, tAPC, of up to 400 us,
measured from vdd reaching 0 V at power down to vdd being back up. The
driver does not know when vdd was last turned off, for example if it is
unbound and quickly bound again.

Sleep for the maximum tAPC after enabling vdd, so that it has always
elapsed before the sensor is accessed. This also covers the 10 us
maximum supply ramp time (tPUP).

Signed-off-by: Viral Patel <viral8854@gmail.com>
---
This applies on top of the testing branch, where the driver was added
in 22e29c7007ef ("iio: magnetometer: add Infineon TLE493D-W2B6 driver").
Jonathan, feel free to fold it into that commit instead.

Build-tested only (W=1, sparse), as my board is not available right
now. vdd is always on there, so it would not show the difference
anyway.

AI disclosure: Claude (via Claude Code) wrote the patch and the commit
message at my request. The delay is the datasheet's tAPC figure I
pointed to on the list, and I reviewed the change.
---
Changes in v2:
- Correct the description of tAPC: it is a power-cycle time, not the time
  from power on to ready (Jonathan)
- Rename the define and update the comments to match
- No functional change
- Link to v1: https://lore.kernel.org/r/20261222-tle493d-vdd-delay-v1-1-9f5f9a13f7ea@gmail.com
---
 drivers/iio/magnetometer/tle493d.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/iio/magnetometer/tle493d.c b/drivers/iio/magnetometer/tle493d.c
index 6d9765ec0559..93a0017e5551 100644
--- a/drivers/iio/magnetometer/tle493d.c
+++ b/drivers/iio/magnetometer/tle493d.c
@@ -91,6 +91,11 @@
 #define TLE493D_ADDR_REG	GENMASK(4, 0)
 
 #define TLE493D_RESET_DELAY_US	30
+/*
+ * Maximum tAPC in the datasheet: from vdd reaching 0 V at power down to
+ * vdd being back up. Not a power-on to ready time, which is not specified.
+ */
+#define TLE493D_POWER_CYCLE_US	400
 /* A full range conversion takes about 175 us */
 #define TLE493D_CONV_US		175
 #define TLE493D_POLL_US		50
@@ -535,6 +540,9 @@ static int tle493d_probe(struct i2c_client *client)
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to enable vdd regulator\n");
 
+	/* vdd may have only just been turned off, so allow a full power cycle */
+	fsleep(TLE493D_POWER_CYCLE_US);
+
 	tle493d_reset(data);
 
 	ret = tle493d_init(data, iicadr);

---
base-commit: 0531f18b3cf9074eba0455214951a50fda55ea2a
change-id: 20261222-tle493d-vdd-delay-4a9480b3f811

Best regards,
-- 
Viral Patel <viral8854@gmail.com>

