Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172003;
	b=Vu/DDvaeGHF2XBujZ4860VgNEFsboQ/OkFmSk4q/q5+GQgPhc0EXjJy8OoQeXVioLwsj
	 sUvC2RrUM9tLZViE7AA2Z5LT6jx4y7sJhNALZ2FPVCEV9QJb3rJj261ALe1QBR0z3LX2u
	 J1RZOrBhdZwFiQWixXGT4ilMorg0ZiEmXn0C+zTLV+A8tMF2/5tVCONS02MASebs1iHRw
	 fA9PCk9Lj0pQlTvg3vEcgWUkeNrFJwz3ZFvlZWWCL7zsHKGgbHezA04ELo6bksODm82fo
	 OPXd/ZcgxThPbEhycAIQ7Sg5MK5wx+XdluADuhrTd84+uZ9bdPIlJQ90A7jx44qXO7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=43Iit3IWV1Iw56A/lAmfjsB6VdP5DsVPwlhQLf9aGf4=;
	b=ms+AZ/pXr6gvvq6UZTDXuzZyxL2D9WEX0pKyQ3sh3RhhE3cc9PmPUrIFLve6qthv6ER5
	 0LSsDTShNN9cXc+7mn//t8zfS9vuu2pa+T30n9ML+lrYx6MMaH5qaNvgnQd4HIUYwyhyg
	 6rYMoJcrxSdv1QSwhP6CN4ed/0O1ShpLE6aFVUrjqhhIz4/FSC1TjgonggZj8Rzlu6m0L
	 AIKO/B2Q+Bgj0j008dLyKd6XWNrxfB0ogxsJjaJN8qDafVjS09u2PR6gb8jvfJyH0jcsK
	 ZNY25p79L/kHhmtLU4TCVks8F3kXwuV/fPh+K0k/CgJi8zdvWCyercuhZaV6Le9UHtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kYICsERX;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A8A606A695
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 00:40:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3A8A606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kYICsERX
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57289376805so11195613b6e.1
        for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 16:40:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796172002; x=1796776802; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=43Iit3IWV1Iw56A/lAmfjsB6VdP5DsVPwlhQLf9aGf4=;
        b=kYICsERXl2x1RUQmgBLDYjSXPxItuJoZ3c9xOU0VN69hmcY0Iy3cgNgCLW/bJKjQ4/
         8uSo8PcWxvEcgE6qJFKQH3LktWngRQTw45mkKsoWwixMiAmxEWkivx3o6V02R66Gn4U3
         /i6Oi73hoPCQuZyX05ZIheFCD3Eh6YtMKxPVbuilLo5oCLYTtnp6/tEHmkMZg6Ktz8fn
         dYjhFHDsuRYLXKMJGyTPYYcEoclPo9xC0Kk6xY1GomN3lvDI/A7xi3u9apDT1qWhk0aM
         R7gBhKR+yWOhxqDtR1nvInrkcsAUrZ9BLRFyLcXJmfo9wE9JEm75CXwbEUZLXuXvK97v
         dwyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172002; x=1796776802;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=43Iit3IWV1Iw56A/lAmfjsB6VdP5DsVPwlhQLf9aGf4=;
        b=kwM87+cgyalBZCM4KWUGlXxQRNSfndYI+qKIk8mfgMupvHNzPy//CQ0NrikjXL3LUY
         tUNn3n9+4W5R2Bu16Fx1Qp/0/Y37Dm8pnHCBDjP92cmsW2094Zb66MYPfqAEcB3FcGBi
         E5By6Ib4okpXZ/ZysfhxDPjxOUwadXkYLX8RiDN6BYTrgmI5vEZ4S3bLqELemE8i3F9e
         gTMom+Cv233SiThwZDSEN8XII9a3ejF/htQe4DLMA8LERH/OED+Xoc5bxlFUAcEVWjKO
         HvaKjcMMEnluBNQvkZaRQsXHfOQDHvS8GhF9bQ4souD/OJWlKoZk03aSUNGtQdsCDZ7p
         ncJQ==
X-Forwarded-Encrypted: i=1; AL+hErEc3ZHF9+TcHIhpV9G7E6lPKOyWKscwlMwjccAv8irZkEWAoZdmFXp2I0TRQoiYOU+crq8p0SI8Ah0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8I9e0e7tv28B50mBgV37HG+PuaXZwgqZwkDlCl4RgSNVsplbzI
	IzUIaLD8kSx1FXs9vu8y1NECoMZ08eZVIe3qDHIL+8h3GX+wcVYLo0g+FLpEnkZgT21po5yBNgo
	9ZsbSl5Q9Zz4EJg==
X-Received: from ilbej4-n2.prod.google.com ([2002:a05:6e02:4e04:20b0:543:4359:a143])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:10c1:b0:575:d57b:6f54 with SMTP id 5614622812f47-57a0771508cmr42175856b6e.5.1796172001841;
 Tue, 01 Dec 2026 16:40:01 -0800 (PST)
Date: Wed,  2 Dec 2026 00:39:40 +0000
In-Reply-To: <20261202003955.3607156-1-dmatlack@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202003955.3607156-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202003955.3607156-4-dmatlack@google.com>
Subject: [PATCH 03/18] selftests/liveupdate: Build objects in $(OUTPUT)
From: David Matlack <dmatlack@google.com>
To: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
	linux-riscv@lists.infradead.org
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
	Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

Build the objects of the test programs in $(OUTPUT), next to the
programs, rather than in the source directory.

The programs depend on %.o, which is relative to the source directory,
so make builds the objects there with its implicit rule even when
building with O= or OUTPUT=. Make the programs depend on
$(OUTPUT)/%.o instead, and add an explicit rule for it that also
creates the object's directory, so that programs can live in
subdirectories.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 tools/testing/selftests/liveupdate/Makefile | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
index 634211c66652..31517a07f531 100644
--- a/tools/testing/selftests/liveupdate/Makefile
+++ b/tools/testing/selftests/liveupdate/Makefile
@@ -23,7 +23,11 @@ TEST_DEP_FILES := $(patsubst %.o, %.d, $(LIBLIVEUPDATE_O))
 TEST_DEP_FILES += $(patsubst %.o, %.d, $(TEST_O))
 -include $(TEST_DEP_FILES)
 
-$(TEST_GEN_PROGS) $(TEST_GEN_PROGS_EXTENDED): $(OUTPUT)/%: %.o $(LIBLIVEUPDATE_O)
+$(TEST_O): $(OUTPUT)/%.o: %.c
+	$(Q)mkdir -p $(@D)
+	$(CC) $(CFLAGS) $(CPPFLAGS) $(TARGET_ARCH) -c $< -o $@
+
+$(TEST_GEN_PROGS) $(TEST_GEN_PROGS_EXTENDED): $(OUTPUT)/%: $(OUTPUT)/%.o $(LIBLIVEUPDATE_O)
 	$(CC) $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) $(TARGET_ARCH) $< $(LIBLIVEUPDATE_O) $(LDLIBS) -o $@
 
 EXTRA_CLEAN += $(TEST_O)
-- 
2.56.1.911.g883d8bcb20-goog

