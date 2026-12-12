Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797076930;
	b=0QG1Pk+7+EmuHe43BDRQJb4BFDfhEOj9SMajbY9bSkNIGMeLSxgrl1B3gXrAvhlXP8aa
	 ZFdU8OCcZ7ewN9jcZ08Qw7qhv0CzmAFFzjDSy0YKKDM44/7rQzVIxhOtKEcO80WccI6PW
	 bvOHzvnGY1XbRyoDC7UlklJ/J65CV82uWUMqWPpQZv1MueTHULjnqLOcHivxaQXSVUSCC
	 dG8WcaOvm2R+JtDQza2AlVJfn51YCnTp5QKRC+Kwdao2ECaX28XH+0M+gSS6dqYNF5wUn
	 1lI30ioqp25qJJLgJEfXDcCmhohUamf2901UbGYO9ttUjCOugoZp8p8BdIScg53t/ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797076930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k7kt+Uh60VzZs56UVsH1uPg6YqXWuVRC1XbyNyqLFbA=;
	b=u+OUr9wYpYHHa3vVhfwWzsh8r4ZNlrCJHfeTWg/bOrMDY0NJ82QKd7CuzrBRiOw1aWv1
	 u4oje5PlJtDY1j47ycFok+4Ol9Gtppws3Fds+r9YDVgW64H0z5Rjz0Xo1I0MNWHcluRSR
	 6vT/UD7i+k/Wh8uyxc2NBNtjIsVFQLfcMJkc/4I2S+K3a0NVbyJSVSKpgUYgEArsFH8Hk
	 0Li4YST9Zd8yEHUXgJiPMvgoyygTchXNguZjfF5LRHRWl9Y5dm66+rqvxrlhNMWpCrKF/
	 ec8uXOz7TYXdmqHksq4LQMM23qMO5qhR5nsyxYnT8hDFTaX0yr8Non50jl0EjK/tqEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m6Jodbrg;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C5F7606A325
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 12:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C5F7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m6Jodbrg
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f0621eec70so17419425ad.2
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 04:02:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797076929; x=1797681729; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k7kt+Uh60VzZs56UVsH1uPg6YqXWuVRC1XbyNyqLFbA=;
        b=m6JodbrguC19W6RgNs79B81AU3wkoDbJHIeq+jzCx6Psc1PDegG+AAteFdCvyrBA7M
         UBNBzSaVYnZx4GrTuAvfRZYq4nyd4lsEQ617unmSrTUSqnIEBsbQDYLg7NS8QzgR+rAm
         cdtXe1E06qNx+cF130Cz3mXMnFKop6QfgT+N2Sp2eCo61tgSnhtIXfRiZ4mU3ASIW/Rk
         6E9u+pW+w9QudQ2Svmc5SRN0NqMK3OtFyDBlYw0XDYshq7wt7Di61afrQTUN3PEZ3W5D
         y54IAilYTT+IvAfBqCmForDQVQpeTsBStoCbW0qHyNbnk/3bB6K70pemv+YmzrVRZwGz
         b36Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797076929; x=1797681729;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k7kt+Uh60VzZs56UVsH1uPg6YqXWuVRC1XbyNyqLFbA=;
        b=2KC017w+EchoE5E9aU5nvI0k+P0eUW80DjlmgtM2QzsHZI4hT7WiwkGTRZTmAOSgA4
         RWtkHcK8RohS0gYHiwl95waHv5AQfu7NgAtZsywJlULr8aCeS45WMyiP68mtQm0YpLmF
         NRt9R8C12vAveoh8LUOALjtAiTsJZc7QBqjExRCbNdKZRjtR6SV26t/JBOw0RduHvOy6
         LDlcxH/0utA0zRz2V66uTBo04ieEXf03q+JovlUIq3SrL6fTOS55cKNaxZ3oAP/mo3eC
         nAUdgLlPzimCvDXfQSGvQ6gQvHuezAgcF55XL4Q1QuXKJz9eLom//3KbMe246DVLCyDT
         51zw==
X-Forwarded-Encrypted: i=1; AL+hErFauQ0xQoRmvXK3UQiA4HQVvviNiKA8skSfbH9oAnEi7ZSO22nlkJtI7jhEiYkLQSGUbePXTccFgqw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsPTanDE+R/upmc6NqIfy6z0HGhp4TwvrDewwQhkUgS9t7W50W
	5k3l7q4XShDkk/lBmX43we/fum9OxOKDLB1aIFsY92iVvrJ+Rm4VHnr0
X-Gm-Gg: AZFdTZclp0ZgM8On4qDs2BdKg34ZCdI0gm5mo7PfVY3j7F3pH8uz49cQYUrLNltWnbf
	66TlRHH4JiW4kSWLsVZ5nYt3KoudkRi3F67aXYAsNBa0nUxxybiTIeevlelp6JG+evrDU/+fyVB
	wuHsagAMiVc3VK0qtap6iVQxDwCZe5QwwxhvyDmDPV3u/OhxF4TU277EVWjiAEDOuXND7ZV4tvT
	BZLu5rNX7p1V6Vc43dVniW81FIHkKM8QXMo63n8JDloR3Cv5i4n9ZLJr3vad5RIsTzrjxyOfse3
	MW4jfV6XxiqNxy8EPabe/2Av+EY8TGt6WHYa3+BY49uK1V9CSiMcyG5mOsDr0an6wmvxotR0sMx
	iC7Qlbdn0FNZcP1hfe50OdCQ7UjQUvkVe6cMO8Ue+r01buZiUq67D53EqDX2utPo80yCCyOtcSy
	OMUHlyjqGTdDYz/8fpghBb89mq1LNBmlxnpZp3WJNpAEqQ9GcnISZG/Ldog7VSm1an83Oe4TGu1
	fwFCoq6+oQ5lctZDxmchff/gm+bwOMjkgVX4p8whd4+BmmB0v++zu71EfJrWBxrE7fMYlZTE7g5
	GIFESripTkhccOASpq0hARiCMwXhZ0SnXtZUpZKB62qagD93iG9M/rVn0c7QwiTYYaZGNA==
X-Received: by 2002:a17:902:cec4:b0:2ea:192a:13b8 with SMTP id d9443c01a7336-2f49f529827mr12827245ad.20.1797076928729;
        Sat, 12 Dec 2026 04:02:08 -0800 (PST)
Received: from Vicious.localdomain ([103.37.82.147])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3078e42sm1922175ad.22.2026.12.12.04.02.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:02:08 -0800 (PST)
From: Ashmit Kumar <work.ashmitkumar@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>
Cc: David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Ashmit Kumar <work.ashmitkumar@gmail.com>
Subject: [PATCH] staging: iio: addac: adt7316-spi: Fix DMA-unsafe stack buffers in SPI transfers
Date: Sat, 12 Dec 2026 12:01:43 +0000
Message-ID: <20261212120144.6836-1-work.ashmitkumar@gmail.com>
X-Mailer: git-send-email 2.43.0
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

In adt7316_spi_multi_read() and adt7316_spi_multi_write(), stack-allocated
buffers (cmd and buf) are passed directly to spi_write(). Because SPI
controllers may perform DMA directly on spi_write() buffers, passing stack
memory is not DMA-safe and can trigger DMA-API warnings or corrupt memory
when CONFIG_VMAP_STACK is enabled.

Replace both spi_write() calls with spi_write_then_read(), which uses an
internal DMA-safe bounce buffer.

Signed-off-by: Ashmit Kumar <work.ashmitkumar@gmail.com>
---
 drivers/staging/iio/addac/adt7316-spi.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/iio/addac/adt7316-spi.c b/drivers/staging/iio/addac/adt7316-spi.c
index 459dd7416b1d..92836075e2c7 100644
--- a/drivers/staging/iio/addac/adt7316-spi.c
+++ b/drivers/staging/iio/addac/adt7316-spi.c
@@ -34,7 +34,7 @@ static int adt7316_spi_multi_read(void *client, u8 reg, u8 count, u8 *data)
 	cmd[0] = ADT7316_SPI_CMD_WRITE;
 	cmd[1] = reg;
 
-	ret = spi_write(spi_dev, cmd, 2);
+	ret = spi_write_then_read(spi_dev, cmd, 2, NULL, 0);
 	if (ret < 0) {
 		dev_err(&spi_dev->dev, "SPI fail to select reg\n");
 		return ret;
@@ -65,7 +65,7 @@ static int adt7316_spi_multi_write(void *client, u8 reg, u8 count, u8 *data)
 	for (i = 0; i < count; i++)
 		buf[i + 2] = data[i];
 
-	ret = spi_write(spi_dev, buf, count + 2);
+	ret = spi_write_then_read(spi_dev, buf, count + 2, NULL, 0);
 	if (ret < 0) {
 		dev_err(&spi_dev->dev, "SPI write error\n");
 		return ret;
-- 
2.43.0

