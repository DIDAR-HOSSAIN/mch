import React from "react";
import { useForm, usePage } from "@inertiajs/react";
import AdminDashboardLayout from "@/backend/Dashboard/AdminDashboardLayout";
import "react-datepicker/dist/react-datepicker.css";
import { format } from "date-fns";
import CustomDatePicker from "@/Components/DatePicker";

const CreateMolecularResult = ({ auth, tests, molecularReg }) => {
    const { message } = usePage().props;

    const { data, setData, post, processing, errors } = useForm({
        results: tests.map((test) => ({
            sample_id: test.sample?.sample_id || "",
            patient_id: test.patient_id || "",
            test_id: test.test_id || test.id,
            investigation: test.test_name || "",
            results: "",
            unit: "",
            result_status: "Negative",
            specimen: "",
            result_copies: "",
            report_date: "",
            methodology: "Real-Time PCR based on TaqMan Technology",
            remarks: "",
            comments: "",
            // Dengue Panel
            dengue_result: "",
            chikungunya_result: "",
            zika_result: "",
            // MMR Panel
            measles_morbilivirus_result: "",
            mumps_virus_result: "",
            rubella_virus_result: "",
        })),
    });
    console.log(data);


    const handleChange = (index, field, value) => {
        const updatedResults = [...data.results];
        updatedResults[index][field] = value;
        setData("results", updatedResults);
    };

    const handleReportDateChange = (index, date) => {
        const formattedDate = format(date, "yyyy-MM-dd HH:mm:ss");
        handleChange(index, "report_date", formattedDate);
    };

    const handleSubmit = (e) => {
        e.preventDefault();
        post(route("results.store"), {
            onSuccess: () => {

            },
            onError: (errors) => {
                alert("An error occurred. Please try again.");
                console.error(errors);
            },
        });
    };

    return (
        <AdminDashboardLayout
            user={auth.user}
            header={
                <h2 className="font-semibold text-xl text-gray-800 leading-tight">
                    Create Molecular Results
                </h2>
            }
        >
            <div className="max-w-7xl mx-auto p-6 bg-white rounded-lg shadow-lg mt-4">
                <h2 className="text-2xl font-bold mb-8 text-center text-blue-700">
                    Enter Test Results
                </h2>

                {message && (
                    <div className="bg-teal-100 border-t-4 border-teal-500 rounded-b text-teal-900 px-4 py-3 shadow-md my-3">
                        <p className="text-sm">{message}</p>
                    </div>
                )}

                {errors.error && (
                    <div className="bg-red-100 border-t-4 border-red-500 rounded-b text-red-900 px-4 py-3 shadow-md my-3">
                        <p className="text-sm">{errors.error}</p>
                    </div>
                )}

                <form onSubmit={handleSubmit} className="space-y-6">
                    {data.results.map((result, index) => (
                        <div
                            key={index}
                            className="p-4 border rounded-lg bg-gray-50 shadow-md"
                        >
                            {/* Test Header */}
                            <div className="mb-4">
                                <h3 className="text-lg font-semibold text-gray-700">
                                    {tests[index].test_name}
                                </h3>
                            </div>

                            {/* Patient/Test Details */}
                            <div className="grid grid-cols-1 md:grid-cols-4 gap-4 mb-4">
                                <div>
                                    <label className="block text-gray-700 font-medium mb-1">
                                        Name
                                    </label>
                                    <input
                                        type="text"
                                        defaultValue={molecularReg.name}
                                        readOnly
                                        className="w-full px-4 py-2 border rounded-md bg-gray-100"
                                    />
                                </div>
                                <div>
                                    <label className="block text-gray-700 font-medium mb-1">
                                        Sample ID
                                    </label>
                                    <input
                                        type="text"
                                        defaultValue={result.sample_id}
                                        readOnly
                                        className="w-full px-4 py-2 border rounded-md bg-gray-100"
                                    />
                                </div>
                                <div>
                                    <label className="block text-gray-700 font-medium mb-1">
                                        Patient ID
                                    </label>
                                    <input
                                        type="text"
                                        defaultValue={result.patient_id}
                                        readOnly
                                        className="w-full px-4 py-2 border rounded-md bg-gray-100"
                                    />
                                </div>
                                <div>
                                    <label className="block text-gray-700 font-medium mb-1">
                                        Test ID
                                    </label>
                                    <input
                                        type="text"
                                        defaultValue={result.test_id}
                                        readOnly
                                        className="w-full px-4 py-2 border rounded-md bg-gray-100"
                                    />
                                </div>
                            </div>

                            {/* Editable Fields */}
                            <div className="grid grid-cols-1 md:grid-cols-3 gap-4 mb-4">
                                <div>
                                    <label className="block text-gray-700 font-medium mb-1">
                                        Investigation
                                    </label>
                                    <input
                                        type="text"
                                        value={result.investigation}
                                        readOnly
                                        className="w-full px-4 py-2 border rounded-md bg-gray-100"
                                    />
                                </div>

                                <div>
                                    <label className="block text-gray-700 font-medium mb-1">
                                        Methodology
                                    </label>
                                    <input
                                        type="text"
                                        value={result.methodology}
                                        readOnly
                                        className="w-full px-4 py-2 border rounded-md bg-gray-100"
                                    />
                                </div>

                                <div>
                                    <label className="block text-gray-700 font-medium mb-1">
                                        Specimen Type
                                    </label>
                                    <select
                                        value={result.specimen}
                                        onChange={(e) =>
                                            handleChange(
                                                index,
                                                "specimen",
                                                e.target.value,
                                            )
                                        }
                                        className="block w-full mt-1 border border-gray-300 rounded-lg shadow-sm"
                                    >
                                        <option value="">
                                            Select Specimen
                                        </option>
                                        <option value="Whole Blood">
                                            Whole Blood
                                        </option>
                                        <option value="Plasma">Plasma</option>
                                        <option value="Serum">Serum</option>
                                        <option value="Cervical Swab">
                                            Cervical Swab
                                        </option>
                                        <option value="EDTA Whole Blood">
                                            EDTA Whole Blood
                                        </option>
                                        <option value="Nasopharyngeal Swab">
                                            Nasopharyngeal Swab
                                        </option>
                                    </select>
                                </div>

                                {/* If Multiplex, only 3 select boxes */}

                                {/* {result.investigation ===
                                    "Multiplex Real-Time RT-PCR for Dengue, Chikungunya & Zika Viruses" ? ( */}
                                {[
                                    "Multiplex Real-Time RT-PCR for Dengue, Chikungunya & Zika Viruses",
                                    "Multiplex Real-Time RT-PCR for Measles, Mumps & Rubella Viruses",
                                ].includes(result.investigation) ? (
                                    <>
                                        {result.investigation ===
                                        "Multiplex Real-Time RT-PCR for Dengue, Chikungunya & Zika Viruses" ? (
                                            <>
                                                {/* Dengue */}
                                                <div>
                                                    <label className="block text-gray-700 font-medium mb-1">
                                                        Dengue Virus RNA
                                                    </label>
                                                    <select
                                                        value={
                                                            result.dengue_result
                                                        }
                                                        onChange={(e) =>
                                                            handleChange(
                                                                index,
                                                                "dengue_result",
                                                                e.target.value,
                                                            )
                                                        }
                                                        className="block w-full mt-1 border border-gray-300 rounded-lg shadow-sm"
                                                    >
                                                        <option value="">
                                                            Select
                                                        </option>
                                                        <option value="Detected">
                                                            Detected
                                                        </option>
                                                        <option value="Not Detected">
                                                            Not Detected
                                                        </option>
                                                    </select>
                                                </div>

                                                {/* Chikungunya */}
                                                <div>
                                                    <label className="block text-gray-700 font-medium mb-1">
                                                        Chikungunya Virus RNA
                                                    </label>
                                                    <select
                                                        value={
                                                            result.chikungunya_result
                                                        }
                                                        onChange={(e) =>
                                                            handleChange(
                                                                index,
                                                                "chikungunya_result",
                                                                e.target.value,
                                                            )
                                                        }
                                                        className="block w-full mt-1 border border-gray-300 rounded-lg shadow-sm"
                                                    >
                                                        <option value="">
                                                            Select
                                                        </option>
                                                        <option value="Detected">
                                                            Detected
                                                        </option>
                                                        <option value="Not Detected">
                                                            Not Detected
                                                        </option>
                                                    </select>
                                                </div>

                                                {/* Zika */}
                                                <div>
                                                    <label className="block text-gray-700 font-medium mb-1">
                                                        Zika Virus RNA
                                                    </label>
                                                    <select
                                                        value={
                                                            result.zika_result
                                                        }
                                                        onChange={(e) =>
                                                            handleChange(
                                                                index,
                                                                "zika_result",
                                                                e.target.value,
                                                            )
                                                        }
                                                        className="block w-full mt-1 border border-gray-300 rounded-lg shadow-sm"
                                                    >
                                                        <option value="">
                                                            Select
                                                        </option>
                                                        <option value="Detected">
                                                            Detected
                                                        </option>
                                                        <option value="Not Detected">
                                                            Not Detected
                                                        </option>
                                                    </select>
                                                </div>
                                            </>
                                        ) : (
                                            <>
                                                {/* Measles */}
                                                <div>
                                                    <label className="block text-gray-700 font-medium mb-1">
                                                        Measles Morbillivirus
                                                        RNA
                                                    </label>
                                                    <select
                                                        value={
                                                            result.measles_morbilivirus_result
                                                        }
                                                        onChange={(e) =>
                                                            handleChange(
                                                                index,
                                                                "measles_morbilivirus_result",
                                                                e.target.value,
                                                            )
                                                        }
                                                        className="block w-full mt-1 border border-gray-300 rounded-lg shadow-sm"
                                                    >
                                                        <option value="">
                                                            Select
                                                        </option>
                                                        <option value="Detected">
                                                            Detected
                                                        </option>
                                                        <option value="Not Detected">
                                                            Not Detected
                                                        </option>
                                                    </select>
                                                </div>

                                                {/* Mumps */}
                                                <div>
                                                    <label className="block text-gray-700 font-medium mb-1">
                                                        Mumps Virus RNA
                                                    </label>
                                                    <select
                                                        value={
                                                            result.mumps_virus_result
                                                        }
                                                        onChange={(e) =>
                                                            handleChange(
                                                                index,
                                                                "mumps_virus_result",
                                                                e.target.value,
                                                            )
                                                        }
                                                        className="block w-full mt-1 border border-gray-300 rounded-lg shadow-sm"
                                                    >
                                                        <option value="">
                                                            Select
                                                        </option>
                                                        <option value="Detected">
                                                            Detected
                                                        </option>
                                                        <option value="Not Detected">
                                                            Not Detected
                                                        </option>
                                                    </select>
                                                </div>

                                                {/* Rubella */}
                                                <div>
                                                    <label className="block text-gray-700 font-medium mb-1">
                                                        Rubella Virus RNA
                                                    </label>
                                                    <select
                                                        value={
                                                            result.rubella_virus_result
                                                        }
                                                        onChange={(e) =>
                                                            handleChange(
                                                                index,
                                                                "rubella_virus_result",
                                                                e.target.value,
                                                            )
                                                        }
                                                        className="block w-full mt-1 border border-gray-300 rounded-lg shadow-sm"
                                                    >
                                                        <option value="">
                                                            Select
                                                        </option>
                                                        <option value="Detected">
                                                            Detected
                                                        </option>
                                                        <option value="Not Detected">
                                                            Not Detected
                                                        </option>
                                                    </select>
                                                </div>
                                            </>
                                        )}

                                        {/* Report Date */}
                                        <div>
                                            <label className="block text-gray-700 font-medium mb-1">
                                                Report Date
                                            </label>

                                            <CustomDatePicker
                                                selectedDate={
                                                    result.report_date
                                                        ? new Date(
                                                              result.report_date,
                                                          )
                                                        : new Date()
                                                }
                                                handleDateChange={(date) =>
                                                    handleReportDateChange(
                                                        index,
                                                        date,
                                                    )
                                                }
                                            />
                                        </div>
                                    </>
                                ) : (
                                    <>
                                        <div>
                                            <label className="block text-gray-700 font-medium mb-1">
                                                Result Status
                                            </label>
                                            <select
                                                id={`result_status_${index}`} // Unique id for each select
                                                value={result.result_status}
                                                onChange={(e) =>
                                                    handleChange(
                                                        index,
                                                        "result_status",
                                                        e.target.value,
                                                    )
                                                }
                                                className="block w-full mt-1 border border-gray-300 rounded-lg shadow-sm focus:ring-blue-500 focus:border-blue-500"
                                            >
                                                <option value="Negative">
                                                    Negative
                                                </option>
                                                <option value="Positive">
                                                    Positive
                                                </option>
                                            </select>
                                        </div>

                                        <div>
                                            <label className="block text-gray-700 font-medium mb-1">
                                                Result
                                            </label>
                                            <input
                                                type="text"
                                                placeholder="Enter Result"
                                                value={result.results}
                                                onChange={(e) =>
                                                    handleChange(
                                                        index,
                                                        "results",
                                                        e.target.value,
                                                    )
                                                }
                                                className="w-full px-4 py-2 border rounded-md focus:ring-2 focus:ring-blue-500"
                                            />
                                        </div>

                                        {result.investigation !==
                                            "Human Leukocyte Antigen B 27 (HLA B27) Qualitative" &&
                                            result.result_status ===
                                                "Negative" && (
                                                <div>
                                                    <label className="block text-gray-700 font-medium mb-1">
                                                        Unit
                                                    </label>
                                                    <input
                                                        type="text"
                                                        placeholder="Enter Unit"
                                                        value={result.unit}
                                                        onChange={(e) =>
                                                            handleChange(
                                                                index,
                                                                "unit",
                                                                e.target.value,
                                                            )
                                                        }
                                                        className="w-full px-4 py-2 border rounded-md focus:ring-2 focus:ring-blue-500"
                                                    />
                                                </div>
                                            )}

                                        {result.investigation !==
                                            "Human Leukocyte Antigen B 27 (HLA B27) Qualitative" &&
                                            result.result_status ===
                                                "Positive" && (
                                                <div>
                                                    <label className="block text-gray-700 font-medium mb-1">
                                                        Result Copies
                                                    </label>
                                                    <input
                                                        type="text"
                                                        placeholder="Result Copies"
                                                        value={
                                                            result.result_copies
                                                        }
                                                        onChange={(e) =>
                                                            handleChange(
                                                                index,
                                                                "result_copies",
                                                                e.target.value,
                                                            )
                                                        }
                                                        className="w-full px-4 py-2 border rounded-md focus:ring-2 focus:ring-blue-500"
                                                    />
                                                </div>
                                            )}

                                        <div>
                                            <label className="block text-gray-700 font-medium mb-1">
                                                Report Date
                                            </label>
                                            <CustomDatePicker
                                                selectedDate={
                                                    result.report_date
                                                        ? new Date(
                                                              result.report_date,
                                                          )
                                                        : new Date()
                                                }
                                                handleDateChange={(date) =>
                                                    handleReportDateChange(
                                                        index,
                                                        date,
                                                    )
                                                }
                                            />
                                        </div>
                                    </>
                                )}
                            </div>

                            <div className="flex gap-4">
                                <div className="w-1/2">
                                    <label className="block text-gray-700 font-medium mb-1">
                                        Remarks
                                    </label>
                                    <textarea
                                        placeholder="Enter Remarks"
                                        value={result.remarks}
                                        onChange={(e) =>
                                            handleChange(
                                                index,
                                                "remarks",
                                                e.target.value,
                                            )
                                        }
                                        className="w-full px-4 py-2 border rounded-md"
                                        rows="3"
                                    ></textarea>
                                </div>

                                <div className="w-1/2">
                                    <label className="block text-gray-700 font-medium mb-1">
                                        Comments
                                    </label>
                                    <textarea
                                        placeholder="Enter Comments"
                                        value={result.comments}
                                        onChange={(e) =>
                                            handleChange(
                                                index,
                                                "comments",
                                                e.target.value,
                                            )
                                        }
                                        className="w-full px-4 py-2 border rounded-md"
                                        rows="3"
                                    ></textarea>
                                </div>
                            </div>
                        </div>
                    ))}

                    <div className="flex justify-center">
                        <button
                            type="submit"
                            className="bg-blue-600 text-white px-6 py-2 rounded-md hover:bg-blue-700 disabled:opacity-50"
                            disabled={processing}
                        >
                            {processing ? "Submitting..." : "Submit Results"}
                        </button>
                    </div>
                </form>
            </div>
        </AdminDashboardLayout>
    );
};

export default CreateMolecularResult;
