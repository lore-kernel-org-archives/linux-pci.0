Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344083;
	b=gSH9I8XHNxSj0KoCMyGZ80d2vx+VrQMZq/va4s7hlvOE8emvriMMNJiIaiyZsgVqH/E7
	 QJMF6FHASk4+RAslvYq92Eqjv60q5/FWHwk5T6vntQTQz6Ea8tqXDtkMRo+cD9KsxbAij
	 Dz9SW1KnifdF9WOX0O2lVm8uebC0qmR3U8q8EqZMhy2zL26IBxE0sr/ZdUD2TLNDaP4M9
	 YkKAPDIil6VfLOb0kr8F79KyLNQgqJCQGb/fJJIxJOdikb6NqL4O40xTaGdPPlgnZwQds
	 tOEQrGbjxiQ/P2U0uq8LfyX42YerTHLbkl9vtUwNZUuxQalf1jyLP1QLNWguvoh0cIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344083;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=uAGyPT7ngLTbEixc9/A2mLsYGkYSKzRu9NmmXBR3Vug=;
	b=aH4oV9YmCHRS75pXJSabInXHaaGSSXKiUv/KxLqkG+70yEEmv1quEeMYtUI0P1Z+D1Sb
	 0/JWVzzIZmTp4K2rEE9RUINdQHTQvZvxzKozTVJ1qI5MSyQY4GSOFt2vhmDSMJ5o1pPL4
	 1+POb4ZkigkMEh/u54uT6ayNVdwlnNGMKpccD9TtsRjBYKkVvLoLNoCTMaRjh79mvyxVq
	 /NEOTdWLrSylQhWOnLgX2G394XCypS9dJYBorlsZ1dNb6RakRIwDmXTSwNNtcKwkghbYs
	 biaa16dvfmHmIvN9AjG7UVdclF05yjNUFVW9mB/ts/wJMQB5oYkoqvCkXaiBu5nHMyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dmExU/vj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BD5F606A326;
	Tue, 15 Dec 2026 14:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dmExU/vj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEC7D1F01564;
	Tue, 15 Dec 2026 14:14:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797344083;
	bh=uAGyPT7ngLTbEixc9/A2mLsYGkYSKzRu9NmmXBR3Vug=;
	h=From:To:Cc:Subject:Date;
	b=dmExU/vj8kSX/5w2L1tevCRjMn9NqaNDsEi+Ubn1O5Zwm/80g1S9uosZfofXvaMM/
	 LRCm1Z4nsM0iLOZTapLHMjDF+Jwnt3FxQM64Zz0cIsJ6uMBkK5Epdl+g3u2fBJOsYS
	 JnplYLRzIsva0eb4dN7Uu19BRKB1jKbObMIedrZNyoh8325t4gnYpi+WSQtVwd5rLE
	 vAAFswqo4y0ugrEnPfgFpx03MJnIEHkJYvpLzagOOZ00uSX8OtTdFU0vhMXiW8ppy4
	 /kRwAFhrxsIrIJKwioc2oU1lbxmrcoQEu1L0ujcQ1xYsL4WRDYT19YFDftAlnyCXRM
	 GjNp6k58lJ7rw==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux ACPI <linux-acpi@vger.kernel.org>
Cc: Hans de Goede <hansg@kernel.org>,
 Ilpo =?UTF-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>,
 Maximilian Luz <luzmaximilian@gmail.com>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Benjamin Tissoires <bentiss@kernel.org>,
 x86 Platform Driver <platform-driver-x86@vger.kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>, Linux PCI <linux-pci@vger.kernel.org>
Subject:
 [PATCH v1 0/2] ACPI/PCI/platform/surface: Fix incorrect acpi_bus_scan/trim()
 usage
Date: Tue, 15 Dec 2026 15:11:40 +0100
Message-ID: <23346337.EfDdHjke4D@rafael.j.wysocki>
Organization: Linux Kernel Development - Intel
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

Hi All,

There is a requirement to always call acpi_bus_scan() and acpi_bus_trim()
under acpi_scan_lock, but that does not happen in two pieces of code.

The first one is the surface3-wmi driver which ostensibly uses
acpi_bus_trim() to unbind the generic ACPI button driver from the
lid device and then it uses acpi_bus_scan() to restore that driver
without the requisite locking.  Moreover, this doesn't actually work
any more after not-so-recent changes because the generic ACPI button
driver cannot be unbound by acpi_bus_trim().

The first patch updates surface3-wmi to use device_release_driver()
and device_attach() on the lid device to get what it wants.

The second place where acpi_bus_scan() is used without acquiring
acpi_scan_lock is acpiphp_enable_slot() which is addressed by the
second patch.  That patch also adds lockdep assertions regarding
acpi_scan_lock to acpi_bus_scan() and acpi_bus_trim().

Thanks!



