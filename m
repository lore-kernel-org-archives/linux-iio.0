Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730965;
	b=rP6/Xs/JXtKygGRqQg08c6Sck2vgobqybjBWwtUlm1sjjxxCjymIaFaHFxHJ33ua2be+
	 oLEilL/fOo9ezny0WAJw3ALVDax8iUdzjiMLW4v5tEu5c4wS+NxoI58G/DQS83chnFT5+
	 38qF+sZI95MOt0pQaYPY9TW9e3DUuhbfLm7Izbj5CE99u5megUTCanXFOSNKZaueue0+U
	 JOO868r58Gb8zdqx9Exw9WaDAQ/7M30FPruZbqgnvrzyraCCeiFMjaWYHiHs5YUgqF7cA
	 9LEG5dXFNmjUMKK37c7JntLz9ePwMTpLMnglGVsFHOOgmDnws/vNFs9guQnZk+hgtAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=4NVHO547PMR9ThaMr546vvp+lTc3dGOEAC0YjVz3r+A=;
	b=FQct8EtqK3TrvJIr4EZWma06CsLSNCH9hQUwoipaiGUB72GWm/76C2atXrgeLnKDGD8A
	 5CdIT1ZaQr9lN+5vXytuDFJBLujOzHpt6sCjtBmGDd9UdOMnkeXf5GKZpH9sUs7t9mfcm
	 8u6pfRhL3hWAKYxgQV1kJN6czml5Lv+Kdnb4cEhhcReXDE+ckaG1RLsbXv2q6GXuBcdDn
	 mWkvR7wM63n3klIL0+GABgmyO0KN9rAywMygNwhytcpwMrAFuOBq10lhnGQLEtlAa1MdV
	 quTIUNZNtfnwKfCMQYM0a7k55oBwqGdo2fmdGozg57CPM//smTLhXngEUQsmg3UV4vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Nfx4vqi7;
	arc=none smtp.remote-ip=209.85.167.70
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com [209.85.167.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BEFB606A68D
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 11:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BEFB606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Nfx4vqi7
Received: by mail-lf1-f70.google.com with SMTP id 2adb3069b0e04-5c39d76f884so1059095e87.2
        for <linux-iio@vger.kernel.org>; Tue, 08 Dec 2026 03:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796730964; x=1797335764; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4NVHO547PMR9ThaMr546vvp+lTc3dGOEAC0YjVz3r+A=;
        b=Nfx4vqi7+SnYIo8yan07LFNsZ9JtQQOs213TiDiZfQZytMhA5YfPdnWXN2CS+r13d5
         jqasOqOkhUEJdF++0vhEBkgkXuyMKBAHOD7tgfb8IKck8UpX4/G3hLdmXRhbTP2G56o4
         7XT3xWflTH7nhNuE0SOLPknlptPv2ND7GLiypcaqO1mfl3u30Ubfrr7XzTBTWG1kVPwC
         yTUOhR7ODpuY/Dwe7Tk0NCaAt/hNZEbNZSymmNl1PLK53HT+AazB/df+WSXg66ZGdlB9
         wtSIzlT0HxYorVrPn6D54Oo0t6iEVJx4305qSfyQOVKveyyEjwRacCaFyszLZguEqavt
         gZCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730964; x=1797335764;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4NVHO547PMR9ThaMr546vvp+lTc3dGOEAC0YjVz3r+A=;
        b=QSjXGKz0Ijtfy0ZE3gpAIEYfjkZ+nS1PpvXR/BCpRnmC2NBsw2T9N7jIO78EhG15ji
         I/gYfweeBbuCjXjQFOycEZNlobJXGdOvoAR3GXUfklaLnIBB4DKbhzSlGhGH0sKHtBIv
         IAVbtfyRxIubrwuVDTh7yIFmTZrYHbkJGuUOx/DwCjYHi4ohB8pQ86AGexGU87lY2RBT
         BjnKET5esbprm88lYX4pFOyC+22dBpk16daEBGVG8KMpiSmzflYD6vkJscfe7Cy2jCMU
         mtKf6i2UQ6fLGBQ+hI+D3l665Wi3WSWMK2v3mNs4+4BC6/ubiAYu4IcDIWZr7FLsEmqG
         O2xQ==
X-Forwarded-Encrypted: i=1; AL+hErEw/MpPKHKwkiK7q85nP4ge7cDlovogyU4x+Cc/ePhpNfodPZIFc9DCSm1hTyTw3QU4JdO+EM1i+7c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFj8KmFpVRzy/ijH7s8aAD2w8oACRLLn9c5ZiTbE1NrkssS1wPB
	LlZmGX1CirDWm1vp9pk7ysgJZrGTZ5qkH8gsxwmM5CHpk3JOZEhr5qUSYNeqtEyYsz/BMLoOULL
	LeveWyrIt1Q==
X-Received: from ljgk7.prod.google.com ([2002:a2e:9207:0:b0:3b0:38fa:6bb2])
 (user=dbalint job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6512:1112:b0:5c1:57b9:90cf
 with SMTP id 2adb3069b0e04-5c385f40d3dmr3289387e87.3.1796730963408; Tue, 08
 Dec 2026 03:56:03 -0800 (PST)
Date: Tue,  8 Dec 2026 11:55:56 +0000
In-Reply-To: <20261208115556.3427527-1-dbalint@google.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208115556.3427527-1-dbalint@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208115556.3427527-3-dbalint@google.com>
Subject: [PATCH v4 2/2] mfd: cros_ec: Load cros_ec_pwrmon on supported ECs
From: Daniel Balint <dbalint@google.com>
To: Jonathan Cameron <jic23@kernel.org>, Lee Jones <lee@kernel.org>, Benson Leung <bleung@chromium.org>, 
	Tzung-Bi Shih <tzungbi@kernel.org>
Cc: Guenter Roeck <groeck@chromium.org>, Gwendal Grignou <gwendal@chromium.org>, mwojtas@google.com, 
	linux-iio@vger.kernel.org, chrome-platform@lists.linux.dev, 
	mfd@lists.linux.dev, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Daniel Balint <dbalint@google.com>
Content-Type: text/plain; charset="UTF-8"

Load cros_ec_pwrmon driver when the ChromeOS EC advertises
EC_FEATURE_PWRMON.

Signed-off-by: Daniel Balint <dbalint@google.com>
---
 drivers/mfd/cros_ec_dev.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/mfd/cros_ec_dev.c b/drivers/mfd/cros_ec_dev.c
index 529a23b804f7..9cf85636b7f9 100644
--- a/drivers/mfd/cros_ec_dev.c
+++ b/drivers/mfd/cros_ec_dev.c
@@ -115,6 +115,10 @@ static const struct mfd_cell cros_ec_charge_control_cells[] = {
 	{ .name = "cros-charge-control", },
 };
 
+static const struct mfd_cell cros_ec_pwrmon_cells[] = {
+	{ .name = "cros-ec-pwrmon", },
+};
+
 static const struct cros_feature_to_cells cros_subdevices[] = {
 	{
 		.id		= EC_FEATURE_CEC,
@@ -151,6 +155,11 @@ static const struct cros_feature_to_cells cros_subdevices[] = {
 		.mfd_cells	= cros_ec_charge_control_cells,
 		.num_cells	= ARRAY_SIZE(cros_ec_charge_control_cells),
 	},
+	{
+		.id		= EC_FEATURE_PWRMON,
+		.mfd_cells	= cros_ec_pwrmon_cells,
+		.num_cells	= ARRAY_SIZE(cros_ec_pwrmon_cells),
+	},
 };
 
 static const struct mfd_cell cros_ec_platform_cells[] = {
-- 
2.56.1.987.g2ec0ab4260-goog

